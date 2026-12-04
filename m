Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382724;
	b=nvdewEFdCR/5Qh7k1m9aHLpEB4EAWVdjOeirQPrujlL56S5Ilq4ggVSvEsZW9oguWpGM
	 t9vggKktOtOL5c2EAnKi2MBWOhzqkZh2Pqxr/WEYFOmXnUbSzJT6ArF2q95n9ptDorWc5
	 pXqKXlzfwVVhB31QP+NHmAQfoCkdM14HNvVxTCz8A98eXbIBoPXg8f2/pua3aCXxCsKTA
	 TDEhUKS1KPWrdoNYJvLi37MGyTUEKMCTMiz71rR8jwxWzQ/2yFFTM5GL2HFSme3kffvHS
	 ltBVZsx6GvmOzsqQfEyDSzmfsnaq4G6lUS7wXG6/H8ygkKpskHcY3mPQIzUux+Veo0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382724;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QDQ4YbSiOt3+TvQksSEBQu1AlgL7cNHHpF44rf6H0M0=;
	b=b1Lx+y3aETIbYCXmgz92kyIm5FTQ0pseNVfDbOLrlkNE25rsZ4Z6qgLTLYkpJJFD7cvp
	 rpF6e/R3EbCxTKRYEvnktzoqBp7VXwy98pfMiWNENhlR8VfvRTYSQaPTGGvqpQBAfY9vO
	 N4zQQXpUDHT7Qlu/dTeffn4DHnl6duH109Im6iTjsLHLsn1DtOuEN9jKSewHgje33us4Q
	 R4jfAcyXg81/28676OBHRILoywd4xVuFQQscI/1069vqxuj5AgWO4R5A9zAsXbIcnfO2n
	 Y3GI9HxJx3OkrA3YUC26wtbP3JSGFW61XC5vK2OQHkWp127ZZ/jbiFhTANxg4HKVTAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w2mVTG2P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618C5606A6B2;
	Fri,  4 Dec 2026 11:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w2mVTG2P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0D1A1F00A02;
	Fri,  4 Dec 2026 11:12:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382724;
	bh=QDQ4YbSiOt3+TvQksSEBQu1AlgL7cNHHpF44rf6H0M0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w2mVTG2P+fiNsIp+JQSrrniiaYYNpCqtj9d7bpyi+TbS1vk3ADhyl7xv2eyzt/m1U
	 IorNdq9SrZW3I9UJT+2c5csn6sL+ktk1FLWOid8xyMOYaMZheEHy0ik+AEtvNNm4Qb
	 4uZQPExm1dkNoHQD47dJy8MPxLdbxp8On5vXNsQc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.18 576/703] scsi: target: Fix NULL pointer dereference in target_dev_alua_lu_gp_store()
Date: Fri,  4 Dec 2026 19:07:55 +0900
Message-ID: <20261204100643.084516833@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit fe5988e8708e1d42cb844bd9ac8f0a51388061fc upstream.

Writing "NULL" to the alua_lu_gp attribute clears the ALUA LU group
association of a device. The attribute can be written again after the
association has already been cleared. In that case lu_gp_mem->lu_gp and
lu_gp_new are both NULL, but the code still calls
__core_alua_attach_lu_gp_mem(), which dereferences the NULL lu_gp pointer:

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  ...
  __core_alua_attach_lu_gp_mem
  target_dev_alua_lu_gp_store

Clearing an already cleared association is a no-op, so return early when
there is no association left to clear.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261026194955694FnXGoQ352dstLk5HPBqCG@zte.com.cn
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/target/target_core_configfs.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/drivers/target/target_core_configfs.c
+++ b/drivers/target/target_core_configfs.c
@@ -2460,6 +2460,14 @@ static ssize_t target_dev_alua_lu_gp_sto
 
 	spin_lock(&lu_gp_mem->lu_gp_mem_lock);
 	lu_gp = lu_gp_mem->lu_gp;
+	if (!lu_gp && !lu_gp_new) {
+		/*
+		 * The LU group association has already been cleared, so
+		 * there is nothing left to do.
+		 */
+		spin_unlock(&lu_gp_mem->lu_gp_mem_lock);
+		return count;
+	}
 	if (lu_gp) {
 		/*
 		 * Clearing an existing lu_gp association, and replacing



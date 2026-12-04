Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386903;
	b=IzOLJtYcVb798/lbb/ymoP+w2X1rbfIdl9BH4h9ICslMe/3OMwqd0k+BF6xSBuZJFxEx
	 ryrOuai6VlGm7qMRtcDa3heXL3vkzJlmE195D+/rmeCRCpe12IX5HuIklvhBeS2+5cgOM
	 NFA0wV9UBF00VcdDjKXTpPMjJp85LfEcSvor9Iyk50NrVcPLiBY1JVKh0ZFE7nawewCh+
	 Ic69X9PPVFoMDjxzFXwrwEFHoO5yN1S4WHPAUlIVgYTYvhWK0qKsgKXEym56N5ZI7bQNE
	 Af4L3Io4njK11qEYBGJazNlHE7U41/CPek/oPpZMJTaK05llUsdU5bRciizwB0j9rTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386903;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GO+NpuhGGvuB0Kyl1UrKLx5WGsDbQDSBXP+pkuMaZig=;
	b=UHzIVpY7Z8Dhya2hfXGpSLjUGGWsOJs54n/3YN+pROesD7sppc5BYUvEXiwgrGReQndj
	 L1ntnA4WN8uIdXiZP6mrJbywmVMZTxAiIyUdLmH0GveY+tN9WsFxFK9/hnNcGyuELXANM
	 op20KDplHQaQYkD+1e2rr4KGOS+BWD4PcbtUSg+tLh1yejx80TG+dheAoXSwcgu3s5/n1
	 DV3uHv3ThODHOl+aW1iCKrkybFhPjoUW7+RXMGarQXNEvSaDuCyV4sJmm1CzhXRuUE+fn
	 gIC7lByh8OtIPKUv7ovzhtfTZ+PwcwJdmyWIuKQ9rNoErz1DuYd7orDM6DgpBZP18Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B9iOhyl+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0826606A322;
	Fri,  4 Dec 2026 12:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B9iOhyl+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46A991F00897;
	Fri,  4 Dec 2026 12:21:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386902;
	bh=GO+NpuhGGvuB0Kyl1UrKLx5WGsDbQDSBXP+pkuMaZig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B9iOhyl+7gGibe+SiMKr6yZDwgZwFw6ksZq5yocRQuzrGKVkx7nVweiOlLvBoWeEB
	 nqcLmj9CQ1L96yazVbwfCDNRuLSaToYb9s1uBgCLTEr8L5KkeQDBGnd4RgsTgSEAeN
	 ezI7Qph3n5bYDn+f5EVdYWkfb4ljF9/z0bBqdD1g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.6 1120/1167] scsi: target: Fix NULL pointer dereference in target_dev_alua_lu_gp_store()
Date: Fri,  4 Dec 2026 19:09:07 +0900
Message-ID: <20261204100731.363426781@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2424,6 +2424,14 @@ static ssize_t target_dev_alua_lu_gp_sto
 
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



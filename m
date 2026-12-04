Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389507;
	b=3z7N7yjBafHC/fS50pqkM85Brsmf3DScMb6krCyqalsn07OFftjZvt9jeXRCDiM+dcyE
	 Y/udiIQ5yWyvo4/EHbq/D5GFHkaf8iVTh260E8I7AYn2ZsE28iSEpveJ156pnP9c1Kbe2
	 8+9VA+4fipwlK/yNQxkhPuqY/Z8nYcSfLeCwXkgcf2YMvZkeAnzSrON/ACtIQrOPsLaT2
	 klgbj+1RE3Zh6kaVcPPbK8ZCRHge1MRZ+CkRB7Umuq6I8vK6WCz0d5FsUQx10hS22n2ek
	 X4qLCQo6utlHRcPBVxBj86C7Ph8wLRtGRc+ZAkX1dinTQ2hmENwaTvGPzruru2nUpJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NVDNy11ZBiuH0zt8AY+tx8KuG1dbZZRqF0a9fG+IuNc=;
	b=3v61C/c/BcBOnkUflEia2OzHnRE3rDX0lRxujQ01HuPnabtil5ABKlxFy/3MHUU8gCqD
	 uYJ7B24Uc8IQQh/a5CPvn0tettIE984DVSiqonkPC5jjCXt5L8NCxWz+Q8XVOU0n8BCYu
	 8JHodtXGecdtm97PKREGRr1htldSmS8zWzXkngYwfSr5DDqpWVXUZaTWy4PxUz9XppTy4
	 ldSugKf4hmxDwMUCJpo3AKjTHAEx6uXKsf9DSvc1jSViO0aZiX5woAhZnCZWR48FN2EGs
	 n1gwHRv7SKOxjHpCXwSg8APEoOudnDxE5E1Xw+DuEyddaG4k2dUBDta1tLOTr/8qUCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qr7Bkvm2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E67606A335;
	Fri,  4 Dec 2026 13:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qr7Bkvm2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3CDE1F000C2;
	Fri,  4 Dec 2026 13:05:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389507;
	bh=NVDNy11ZBiuH0zt8AY+tx8KuG1dbZZRqF0a9fG+IuNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qr7Bkvm20ZAHWChgAEwMeBXnhIU5xCewwLBoif85lcevXg3nJypquLKKzgV/+xz3g
	 WL3NlxXrorjSYzzkjvtqvfNe7fkPLJt4SfAYdwIMgmlOXhDQS/aVw0jIOWr3aO3PIa
	 pq2O2IuZE+2LzY5PTM65a4lbZeBV7D6IbsYGM0K8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.1 1015/1059] scsi: target: Fix NULL pointer dereference in target_dev_alua_lu_gp_store()
Date: Fri,  4 Dec 2026 19:09:06 +0900
Message-ID: <20261204100710.270142009@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2377,6 +2377,14 @@ static ssize_t target_dev_alua_lu_gp_sto
 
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



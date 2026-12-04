Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379665;
	b=YfbMxnZp+1x+w2xT+Jvw1+0Ayjko+lW08a1yqCZSnwAuqDFx8rRbLAY6UNZjmHaqEltn
	 JHMN+rEKhbcMIGxXHybcaEbAUg+ilBWjcDIbxL+McHf+jyG4s/IDuAV4hih9RQyiCuGET
	 f0nMjYBLQcxFV6OzbuxWD9/uGYgTqZhP/WyBhXHnsPV7bzqM7tWIYsBPgIAzSgUki1uoK
	 3b2+c2vkQCgifHCHWMxhlzs+WM9NVdcgk0EX4CeDqC8zG6HNcPTlObjhfAIzopGt8LA87
	 00t3heGmUyqqBEPXajb1R6mvzZCe1oizr1ci/aIhM3XY9I8F3j7wmmQSqa55seyjRtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379665;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fClAefk5l0tfXtDZH/d25N4eOyqJgNx6TSfVVMBdQ1c=;
	b=eOE24BfO7BGvj9S/VKZsVz9BxAMJNBB2ANM8+pl9sB0mgwrk4S/X7HTYILXJXgHpW05y
	 nVUkGv7BMDzv6JxNLa3PFJMjR5SALXiW2xHKQiHuYVBPXe1lpJ2PXpJ3DXnGhnRCLVORi
	 VMANM0KQJR8npRZ6NDB7jwzbwUZy6kJ7D8NXp2NjDbSqqQZ9RQaXXc/x8ruqM/FIVEEE+
	 BxPPPy+djxQTWOBNGgo2bwhkBQEwU4T/JtwRF/qU+egKBOycAJYGmxQircPvs3kmMDLER
	 mxaQV3Fk1lFjUz8Lshi6SdzGC0U6fDtfRFGw/8qe0Zsedc8aL4YHBiNM8dIEyWj2tpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bJBJtV2s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7899606A32C;
	Fri,  4 Dec 2026 10:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bJBJtV2s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4F3D1F0092C;
	Fri,  4 Dec 2026 10:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379665;
	bh=fClAefk5l0tfXtDZH/d25N4eOyqJgNx6TSfVVMBdQ1c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bJBJtV2s967bzJrEFzn/wUGUSXTXpjH4H1vqvc0XL6PHuPT/4SQMOXAzJd02z1lIU
	 1PUGZBFRub4H5N69ULvLhRM/+QUZuMVsrn0Xod3BJNQP1TZ36q7EpFsqccdn24Dx/D
	 xjrH1U12WVetilu47sAjIhv4t2cSiM7xg8RyYhUI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Hilliard <james.hilliard1@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0039/1059] ptp: unwind partially completed virtual clock creation
Date: Fri,  4 Dec 2026 18:52:50 +0900
Message-ID: <20261204100645.059815894@linuxfoundation.org>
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

From: James Hilliard <james.hilliard1@gmail.com>

[ Upstream commit 3dea778260e3dddf30651a6913d87a42861346a2 ]

n_vclocks_store() publishes the new clock count only after every child
has been registered. If a later registration fails, it returns without
unregistering the children already created by that request. Those clocks
are left out of n_vclocks, and a subsequent request can overwrite their
index entries without removing them.

Unregister the newly created children in reverse order and clear their
index entries on failure. Leave the previously installed clocks and
their count unchanged. The n_vclocks mutex serializes this rollback with
other sysfs changes, and parent removal drains the store before walking
the children.

This was found by code inspection while adding initial PHC sample error
handling to virtual clock registration.

Fixes: 73f37068d540 ("ptp: support ptp physical/virtual clocks conversion")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Link: https://patch.msgid.link/20261026-ptp-vclock-sampling-v6-2-e705612541f1@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ptp/ptp_sysfs.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_sysfs.c b/drivers/ptp/ptp_sysfs.c
index df43f40482e4b..f723fefa4eeea 100644
--- a/drivers/ptp/ptp_sysfs.c
+++ b/drivers/ptp/ptp_sysfs.c
@@ -212,7 +212,7 @@ static ssize_t n_vclocks_store(struct device *dev,
 		for (i = 0; i < num - ptp->n_vclocks; i++) {
 			vclock = ptp_vclock_register(ptp);
 			if (!vclock)
-				goto out;
+				goto err_register;
 
 			*(ptp->vclock_index + ptp->n_vclocks + i) =
 				vclock->clock->index;
@@ -244,6 +244,12 @@ static ssize_t n_vclocks_store(struct device *dev,
 	mutex_unlock(&ptp->n_vclocks_mux);
 
 	return count;
+err_register:
+	num = i;
+	if (num)
+		device_for_each_child_reverse(dev, &num, unregister_vclock);
+	for (num = 0; num < i; num++)
+		ptp->vclock_index[ptp->n_vclocks + num] = -1;
 out:
 	mutex_unlock(&ptp->n_vclocks_mux);
 	return err;
-- 
2.53.0




Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442665;
	b=IQq0MBoskaU905JTBv5LhK2yL9B6u9uaR7wYvCTSAh0NWbnoOKTzmYpqMdNNXI5d5BIO
	 d7CZZEhuXJdJB6Nd4w3ch+8GPGcZ0y+188ijoiiwN8VQf/0khl/NdgHRAmG+O77LxThCJ
	 27dFvgJXPq9PpSiDsj7dJL5GQwLoTjj/MqFM/GOGtW/ci1DYNLA64hT+sFMMjxZnfDa5M
	 C6eEQySv3Iei9qmMpuRv/xhZqHj4Aq/hDhwBdbec24cPtGoenl1PQIAjjOChPNuC0+oHL
	 m/8UR2o4uIms3DCKBedPN4JUzIyammOHQfVQg42yOf82vUd876J9EsuNMIwS2yebmJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442665;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=abnF7wTJjRZNnxI5viLl6HAizM5s1eJvCnpfeNTrVOI=;
	b=N7Q6+LQ5lWS8Xbnc+9KX5Zs2+8NR3ctQy2P6AggP/9s0mD84+WEO4HPyOWDi6bGrGGbB
	 kKsYLwR2HNOyidvdZD+JZ55YIKj+LzJc1LhQ/F7u1utww58enT7XAvizbnwFBKOoldEkX
	 idk/rQkrBjhuIW2RDQ5+rn3Ho/9rKZwav+uP8tvUPGUQzRq91hniDLadsqxcHWA6j2cGh
	 FUGlswZMrmqZTMK82devHnn9OOTRgk2r2+de+kR1vCpxx1pA/VJEY9K4tLxqGQPVLcw+X
	 GwAOn2e/gyx6rNQNSUf2Tno6sca1977UeaqjLPoqa7tnXGzYrc/UwYw1rtNOiGTWy9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="G/UDpyQU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8558606A322;
	Wed, 16 Dec 2026 17:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G/UDpyQU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E74141F00936;
	Wed, 16 Dec 2026 17:37:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442665;
	bh=abnF7wTJjRZNnxI5viLl6HAizM5s1eJvCnpfeNTrVOI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G/UDpyQUSeaameVftzHdwbq8+Fqsh4iYh9nvlxhSrypqedNdWkfJRL98mSWegFKEg
	 NJ04g+gR4d83pc1fF65J/OL+bcU0Rr+WHIvU0oN1GXOAT5NMu4t21eT7XvY899z7ci
	 97z6RlTfDGk0xff26gdhfGkzVFTKofVSbK5Y2254=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 079/631] tee: optee: allocate a bitmap for all valid notification keys
Date: Wed, 16 Dec 2026 15:44:15 +0100
Message-ID: <20261216145256.157412326@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>

[ Upstream commit a06ba9d002b09160f99b19996ea244726765811a ]

Notification keys are checked against an inclusive maximum, but
optee_notif_init() passes that maximum to bitmap_zalloc() as the number of
bits. The bitmap is therefore one bit short. When the maximum key is a
multiple of BITS_PER_LONG, accessing that key reads or writes beyond the
allocated bitmap. Word rounding masks the problem.

Allocate max_key + 1 bits so that the highest valid key has storage.

Fixes: 787c80cc7b22 ("optee: separate notification functions")
Signed-off-by: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/tee/optee/notif.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tee/optee/notif.c b/drivers/tee/optee/notif.c
index 05212842b0a50..31c84b4790bef 100644
--- a/drivers/tee/optee/notif.c
+++ b/drivers/tee/optee/notif.c
@@ -110,7 +110,7 @@ int optee_notif_init(struct optee *optee, u_int max_key)
 {
 	spin_lock_init(&optee->notif.lock);
 	INIT_LIST_HEAD(&optee->notif.db);
-	optee->notif.bitmap = bitmap_zalloc(max_key, GFP_KERNEL);
+	optee->notif.bitmap = bitmap_zalloc(max_key + 1, GFP_KERNEL);
 	if (!optee->notif.bitmap)
 		return -ENOMEM;
 
-- 
2.53.0




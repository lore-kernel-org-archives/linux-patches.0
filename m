Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438834;
	b=yTpeIFnctaSzQZPMJ3AW3FLGWj4Lk+PnGcdS5HRSuJOL244VhoOfkNLN4Phn3SKvdayH
	 okZoOdNQ5A/X68B6dbLBzlAYiW1lffaXc79n7Y5Pbg1g6bWasJ1SutgQNJZflUaiUaom+
	 qK1O2yn0nhhrlfgiw/f/SQPcuc6rZ39eVIAech/BybGh21MQCo6SeK7lDkYrpT8T59A2F
	 qMTxAMHvxqKcT/ilOpwymKGDVpVhpEo8tOfsQD4CPeTyy2KvWRtfJTLayKuYayPLK2ByR
	 5CAcf33h3YwHkwbJGzHnxVfvxFjwvWoJVL/XX7glF3G/IUpC1YEe1F7IU0J/F/nvZGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438834;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7lqRek3lOyMFRb11idCmfNTc8RRJb3T3RokT3Jwrxds=;
	b=f8jPRKEX6rPbnT0NtCSWe1uK4OFVRtf5uAIqaMtamO8jFiji55WoTS+EnYwPRtIqt5Sh
	 6ARORX70MItIF8pUffvTa5gcu/bj2UKRGO7COzd2XTwacu29BGCnNUd8Df/2Oi9i+fJNP
	 Vsfka1J8sM0tU048xbBF+YhLO3mJNzkdcMuIkZAcvQ+m4gXBNMPeFOzVJr+fjqy3AnvdI
	 B1i5UNI6mUBLlTZl0y3iawUN2+EOPwUpyIQpAwR2iF5dbodXazciVfOJDcEjChbe+rOYz
	 kt0kI2s2tr2EYzWikxChgw2DLAsrepItWRVvOPgil92nqdyldHPi4djJDoe4yTmE9Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bVz7RcVw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5C0606A31D;
	Wed, 16 Dec 2026 16:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bVz7RcVw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CDE01F01568;
	Wed, 16 Dec 2026 16:33:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438834;
	bh=7lqRek3lOyMFRb11idCmfNTc8RRJb3T3RokT3Jwrxds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bVz7RcVwvD4qNdNF0B/U+fMhGiMxHPNDANl3TicIohQjUqwtqB/tkrgNgSdap7yEv
	 yThMJPxEOIQR9S/fAbY+OJiJJCdWw+zXnx0oFgkcH5a1AU79IAl0iIZ6FDFtuHa2ek
	 FTLWuMEfbVb1jutXXoueDBWRqzaaVIiB6fQZpOhY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hongyan Xu <getshell@seu.edu.cn>,
	Jens Wiklander <jens.wiklander@oss.qualcomm.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>
Subject: [PATCH 6.18 485/986] tee: avoid accessing dma-buf shared memory after put
Date: Wed, 16 Dec 2026 15:45:44 +0100
Message-ID: <20261216145340.663036997@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Hongyan Xu <getshell@seu.edu.cn>

commit 76313284b6a34ae7fde7ce18f815d25bdb1f5e62 upstream.

param_from_user_memref() obtains a temporary reference to the dma-buf
tee_shm wrapper by ID. If closing the shared-memory file descriptor races
with the ioctl, this temporary reference can be the wrapper's last one.
tee_shm_put() then frees the enclosing tee_shm_dmabuf_ref, but the function
still reads ref->parent_shm and ref->offset afterwards.

Save the parent pointer and offset before dropping the wrapper reference.
The additional parent reference keeps the parent shared memory alive for
the parameter list as before.

Fixes: 146bf4e75eca ("tee: new ioctl to a register tee_shm from a dmabuf file descriptor")
Cc: stable@vger.kernel.org
Signed-off-by: Hongyan Xu <getshell@seu.edu.cn>
Signed-off-by: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tee/tee_core.c |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

--- a/drivers/tee/tee_core.c
+++ b/drivers/tee/tee_core.c
@@ -397,6 +397,7 @@ static int param_from_user_memref(struct
 		}
 
 		if (shm->flags & TEE_SHM_DMA_BUF) {
+			struct tee_shm *parent_shm;
 			struct tee_shm_dmabuf_ref *ref;
 
 			ref = container_of(shm, struct tee_shm_dmabuf_ref, shm);
@@ -409,10 +410,11 @@ static int param_from_user_memref(struct
 				 * list instead of the shm we got with
 				 * tee_shm_get_from_id() above.
 				 */
-				refcount_inc(&ref->parent_shm->refcount);
-				tee_shm_put(shm);
-				shm = ref->parent_shm;
+				parent_shm = ref->parent_shm;
 				offs = ref->offset;
+				refcount_inc(&parent_shm->refcount);
+				tee_shm_put(shm);
+				shm = parent_shm;
 			}
 		}
 	} else if (ctx->cap_memref_null) {



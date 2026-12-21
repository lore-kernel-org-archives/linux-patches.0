Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869096;
	b=4PWrZUIoUKq4wna691ejec11G5rXvrDfKSzpDVS2S5kN/PAZyhnPwg0u6zEoVDQMIWAp
	 uQ35bxvy6Q2WZKowMX8Eos3akkrWSw7yJYAuzeQ5/LEDd0WjCrY2iu4DmjHxauLYgnB7+
	 dO/WVGe4zgnQuMPBOVxVUgFtLR8bT1CH2aoqBLG5bR4RqYOwJoquo11KBM8eKXs2xHB7g
	 D6equwktwUKnAPKgdAoM/40VoXToyNcH6b7J7AtTLA4KpTEI7yuO5BVn3lYVfKRM73v1k
	 PUzhnexVL0lgYcqEWlxezOrKbX5Y879hUNJdFd6jA+XUu6ApOGSZHLNdltZNbebUDLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869096;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8+ON1Rg8UWx5VF7NoytkCs3Mk42T/Ck9L+aaKOh7K+M=;
	b=mfbuLq0jEv9hhafDlSLqyxfnATrLmeGeF1w0r5Rwsar/1wGPjL1SGdIKJQtiUvC436q9
	 uoeKX4pW79uxGlBCb9rk5U4m0NmhKZkkwhTNlCZic0M01wCQOqCzIuWa17oVJdV2fdbft
	 pFx2awtVhTrAxmKdNzUHJSrb4e3maPPG/0NNTEKfixmBzvE+B1Zoxlv8Ymx9v6H4yx0Ji
	 1RaEwux1zPwFxUUcAx/BhhkUuXP7wOj7usr7S6Fn45U1YufieRERyt4wJBwEpO3bOsdsF
	 jdq6EIRM271RtS76RpJP0z+X3GsYXy5xGieYdqXpnaBwdreUTMYhE10Ykec9xvQZWIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=td9QyE23;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47FD606A336;
	Mon, 21 Dec 2026 16:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=td9QyE23
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF8731F000D9;
	Mon, 21 Dec 2026 16:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869096;
	bh=8+ON1Rg8UWx5VF7NoytkCs3Mk42T/Ck9L+aaKOh7K+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=td9QyE23iIiCSBqaIGE/cQ+cXcb5NkHGFv7Xr/B3TaRCtFrR4gT9BXOq98Hc0tccf
	 Qk+p+dIYnR7JTGKTyMBMEXMAoO0UXfsF5yfxUx58oi1YnNVbG3Ew48JqpJjuDelK+z
	 zxLJekB861B0gk6GIyK+TaVFehAK9Jnq7599nE/k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ayush Yaduvanshi <ayush37735@gmail.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 258/359] idpf: fix kernel-doc parameter descriptions
Date: Mon, 21 Dec 2026 16:52:38 +0100
Message-ID: <20261221155112.044319769@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ayush Yaduvanshi <ayush37735@gmail.com>

[ Upstream commit 014d795c73837ea2339a4ea8e8f82c6e959b845d ]

Remove stale @vport parameter descriptions from

idpf_rx_desc_rel_all() and idpf_vport_queue_grp_rel_all().

Signed-off-by: Ayush Yaduvanshi <ayush37735@gmail.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Link: https://patch.msgid.link/20260925000244.72480-1-ayush37735@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: a190340ae1fb ("idpf: fix use-after-free in the PTP auxiliary worker")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index af3213eae393e..e1dfbb3c94d16 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -487,7 +487,6 @@ static void idpf_rx_desc_rel_bufq(struct idpf_buf_queue *bufq,
 
 /**
  * idpf_rx_desc_rel_all - Free Rx Resources for All Queues
- * @vport: virtual port structure
  * @rsrc: pointer to queue and vector resources
  *
  * Free all rx queues resources
@@ -1394,7 +1393,6 @@ static void idpf_rxq_group_rel(struct idpf_q_vec_rsrc *rsrc)
 
 /**
  * idpf_vport_queue_grp_rel_all - Release all queue groups
- * @vport: vport to release queue groups for
  * @rsrc: pointer to queue and vector resources
  */
 static void idpf_vport_queue_grp_rel_all(struct idpf_q_vec_rsrc *rsrc)
-- 
2.53.0




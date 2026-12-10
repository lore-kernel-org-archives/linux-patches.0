Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913519;
	b=qkot9nf/Xi15vn3uh7EDLCOZEP7R7O7vam2R9bWoR1h0Ji0J7+OLFtPKhpqwYaJh/x9M
	 /NivQ5ncTn3bwBc9QSF716vhMtUvHxT1Mzd7ktwuTajLE9WAJqnXcy90HkVfqH6Ja4KQN
	 +HKDprCD9WlYtXuCsg2MIePElBnDXHnmZNBx8eNFTuWCQRKb3SbAvX0pBAnQwIRVCwHDT
	 Z8B++lystAFMu5S8q0IxDR9Sdla/A8JbbSqDy0h9FIkhys6oHPdCNadIDJPKkU2EX1ygm
	 8NhoppeeVXZACLnD9ECXryyVlqzJNtpW8EHEL+G3bt7QGWz24PFcz0covovcGjXPyfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913519;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AabDRp9FUlpYC4ZzrvedkfEApYyxEnnbrh3FDsKnrXY=;
	b=TFhQzWCalK4ViMu96nQFTZRiofGOF6H1cIIpfDUJfxkwWXPFYXhm5jGHFl+5KaH/KMWZ
	 1pR4zsOTHnp3My4Qy7xMClv5PIqu9IBXimuF5Xz7pjyT/QUzy9Z1LWYZfWbylGGMg6r84
	 Wa6lkx2dIx+Gso3/66Eu20bAwjghPthkorcAOEEW1nnsyCdRf190rsd/FqY7oo1gxxKll
	 Y+C3bEfZl9gsKri7TXYeRRVksOTAx9eI5ab8kMiFbR+M3ettMan1z8eFe4eGnxfSwusoD
	 xh8LtNT8JkS/rvSKtxoTrD2MUke3+aXRbYaQ2c1VnaArwVtLUP/UMcuRAztYV924gVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="c5/Q5eJO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37263606A31D;
	Thu, 10 Dec 2026 14:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c5/Q5eJO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 848AA1F0092B;
	Thu, 10 Dec 2026 14:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913519;
	bh=AabDRp9FUlpYC4ZzrvedkfEApYyxEnnbrh3FDsKnrXY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c5/Q5eJOCK4iJJ/zKHCKPOfp6h5joAIcU2tua0FAjSHiWFE2TxdNaw5X+RN4Y6EuT
	 NCzm8ZwOKDcrbUqoLvURmPqqLp6iWN3f6vbbuP1EOV703QAKmmdUPSgdi0fKJ0UpyM
	 KMiEsHRZNeiKCDllJxNS4cke+UBuu3nFQG1bJ6Vk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Andrii Tereshchenko <opensource@andrii.net>,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Steffen Klassert <steffen.klassert@secunet.com>
Subject: [PATCH 6.18 527/588] xfrm: iptfs: make room before copying a continuation in reassembly
Date: Thu, 10 Dec 2026 14:39:59 +0100
Message-ID: <20261210134045.307714646@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Andrii Tereshchenko <opensource@andrii.net>

commit a914eda8aad70a9994a2ed326db4c09bc24dc101 upstream.

When iptfs_reassem_cont() cannot share a continuation as page frags, it
linearizes the in-progress skb and copies the data in with skb_put(),
without checking the tailroom. An skb started by iptfs_pskb_add_frags()
has little room after linearizing, so a larger continuation panics the
kernel in softirq:

  skbuff: skb_over_panic: ... len:2884 put:1442 ... end:0x6c0 dev:eth1
  kernel BUG at net/core/skbuff.c:215!
  Call Trace:
   <IRQ>
   skb_put.cold+0x1f/0x1f
   iptfs_reassem_cont+0x242/0x760
   iptfs_input_ordered+0x382/0x3e0
   iptfs_input+0x24d/0x630
   xfrm_input+0x12a5/0x29f0

After linearizing, grow the head if the rest of the inner packet does
not fit, and abandon the reassembly if that fails.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 5f2b6a909574 ("xfrm: iptfs: add skb-fragment sharing code")
Fixes: 0b352f83cabf ("xfrm: iptfs: fix skb_put() panic on non-linear skb during reassembly")
Reported-by: Piyus Kedia <piyus@iiitd.ac.in>
Closes: https://lore.kernel.org/all/20261119142308.3272570-1-piyus@iiitd.ac.in/
Link: https://lore.kernel.org/all/20260908224855.1591147-1-kuba@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
Reviewed-by: Fernando Fernandez Mancera <fmancera@suse.de>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/xfrm/xfrm_iptfs.c |   10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -910,7 +910,15 @@ static u32 iptfs_reassem_cont(struct xfr
 	    iptfs_skb_can_add_frags(newskb, fragwalk, data, copylen)) {
 		iptfs_skb_add_frags(newskb, fragwalk, data, copylen);
 	} else {
-		if (skb_linearize(newskb)) {
+		/* A newskb started by iptfs_pskb_add_frags() has little
+		 * tailroom after linearizing. Make room for the rest of
+		 * the inner packet before copying.
+		 */
+		if (skb_linearize(newskb) ||
+		    (skb_tailroom(newskb) < ipremain &&
+		     pskb_expand_head(newskb, 0,
+				      ipremain - skb_tailroom(newskb),
+				      GFP_ATOMIC | __GFP_NOWARN))) {
 			XFRM_INC_STATS(xs_net(xtfs->x),
 				       LINUX_MIB_XFRMINBUFFERERROR);
 			goto abandon;



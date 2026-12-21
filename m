Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869500;
	b=sDBKBQhg4dDuyw8h4xKr46XY8aAJrcMZ4Z+kjKVeE7awxwqsH2NvUi+Uchzt3U1iEOTW
	 PtKeHFbqZmulrrblCfL2lkdaeiOj3iyKocbBe6IhdPdDlvGaCM27P6ouG3kGqfOC0HO6k
	 ZurriEb1KsgiSYdqpkZ3QDWg9EWmIiztoatMukfK60mHdG3aPxDVjMU+NHwvNW1X7axH8
	 vh1jWLuH+6CO7zmfy03QGxHViG2Y/sV3cS3NnNpo+H/hwkXOAe0TJ2qRmb6ZDfFrSlpOA
	 ejOcsLIqXvBcMwH/b78d8osqUJAy1Yy9OCeFS4xNzmQ2kiGFd+R1r5BC/LotmHBhtqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869500;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rT4hlqXL4atd1BjFOfSApJGX0vDf8qMykrvgyhxk5sE=;
	b=lytZI/o+bCQCq9jE67vSmjeHreVzjwz25emyN5QwdqHmE7wuzo7lcKbN/bOxNDlWsq3O
	 G2GmV6QiydS03H3DFskoTYKDBpWPOjI1hyAa3Lql9uW0YCnakkHCAbQ9VO5h9Qj5GWNsw
	 V3LOG7Q2PHqwrIkfxuxNbf8V7yFXAIBpYRwGMzy1kM6FlCezYIZmRcweDiuM4KPfy9bze
	 D7Arw9Pe6QC4N5TwZAXqzM6qn4d8+en3sneEe3PYN9f5JGff7ShOQsvhxW/FX7agisRnQ
	 jO0F+NS9F/B5fS4fWVjxMlIs0i0KeW2HKCi2JOXf/zOueL6hNgSxC/6Zj32gIv5CIsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RblVr1vK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D711C606A682;
	Mon, 21 Dec 2026 16:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RblVr1vK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 438331F000D9;
	Mon, 21 Dec 2026 16:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869500;
	bh=rT4hlqXL4atd1BjFOfSApJGX0vDf8qMykrvgyhxk5sE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RblVr1vKaZYVedHWBnBpEHTjZruXc7U41sbkHPmp9NybA6/BvA93fDtfzj1xJj8nB
	 FfwJsIOoF044dP0hG/dlYr+h4wl8h7O3ZgbICGpZbT65iybWD8rSdtyrqkL2ot3Y2S
	 p/0aVwj81umyeEWy0xKlc6cDaGVqyRSuTDCJMTeM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Janis Edvarts Lacis <janislacis06@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 060/336] tun: reject iterators that are not user backed in NAPI frags mode
Date: Mon, 21 Dec 2026 16:50:01 +0100
Message-ID: <20261221155104.720689893@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Janis Edvarts Lacis <janislacis06@gmail.com>

commit 892a4baa8285125e7463f40e462979e17063cdcc upstream.

The fragment allocation loop in tun_napi_alloc_frags() assumes that
the underlying iterator is of type ITER_IOVEC. However, an io_uring
fixed-buffer write to /dev/net/tun uses an ITER_BVEC iterator, causing
the loop to interpret bio_vec entries as iovec entries.

This can result in an SKB where the sum of the fragment sizes does
not match skb->data_len. Consumers relying on skb_frag_size() may
access uninitialized fragment data, potentially leading to kernel
memory disclosure. The length mismatch was reproduced using an io_uring
fixed-buffer write to a TAP device, see the reproducer code below.

Reject non-user-backed iterators in tun_napi_alloc_frags() with
-EINVAL. Route both early rejection paths through the existing free
label to release any skb cached in napi->skb.

The bug was discovered by looking through patchwork and seeing Willem's
response to Sashiko's review. Tested on an x86-64 QEMU guest with 4 KiB
pages.

Fixes: 90e33d459407 ("tun: enable napi_gro_frags() for TUN/TAP driver")
Cc: stable@vger.kernel.org
Suggested-by: Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Link: https://lore.kernel.org/netdev/willemdebruijn.kernel.3587ccd7685e2@gmail.com/
Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
Link: https://patch.msgid.link/20261209164314.12382-1-janislacis06@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/tun.c |   11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -1421,9 +1421,16 @@ static struct sk_buff *tun_napi_alloc_fr
 	int err;
 	int i;
 
+	if (unlikely(!user_backed_iter(it))) {
+		err = -EINVAL;
+		goto free;
+	}
+
 	if (it->nr_segs > MAX_SKB_FRAGS + 1 ||
-	    len > (ETH_MAX_MTU - NET_SKB_PAD - NET_IP_ALIGN))
-		return ERR_PTR(-EMSGSIZE);
+	    len > (ETH_MAX_MTU - NET_SKB_PAD - NET_IP_ALIGN)) {
+		err = -EMSGSIZE;
+		goto free;
+	}
 
 	local_bh_disable();
 	skb = napi_get_frags(&tfile->napi);



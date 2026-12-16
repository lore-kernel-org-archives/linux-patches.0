Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438597;
	b=p2Rqzl3Z0na1TIvyxvzrdlnqaOLWc3yUXrRbRm7U1Nf97v0m4x/vPcRg6G6EAN2pDIPx
	 iM+YFWlqyi9ZFVUMUV6WzMbdTbU+37z0UH0eTl2shbPzRPWOUqtdQEha4btJZ8KiHCYG3
	 IisoWo+f4ZpoHAktPSWLQ8mC5cDFVY+/02tmmchIDHlOMD0uEmLlt/Fxlz4LlmF/P9Lzj
	 p38qdhcKN6L/jElxSErCK9AIKTSiI7Xe2TNotGTyI4kSO2/YBt0Tf1gFooKhYlhnzZ+oz
	 wIw/DPJeKNaF6gLrmnQRVHjvDKRmhcZb1r5qgisZrEtlUIenIVRfQ2ysn4piJX5UbRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438597;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k08DN9kIGworaDwkBdKB5L2mx+LtO3SLaVZ/Uwg8sEA=;
	b=vst1AytNuMi/qaW2F6aVRLlAST4JQ7fKwsnRcSZ1nSnl31nDhk2DpvYLI1roaXsTaaun
	 fuK+ZQSWl+qOGyuvnfqF4gPQzvGb45Qekfixzn/LNJCob+SxHTF9fCCGbnIj1FHa8sO1U
	 ZWFoOi5mWj0quVmfsxLN3W0gjToXfD3P0jB4Qp6HjmuHptEr1Gq2gnMWJDUFZsQn1c19h
	 aPPCfcor8cYsPoxNpf3cAsNPHJxWGWeGXV8MoEaUL9wUEKv9BUwMN2r0WamQ6SWlkZz64
	 NP1CFr6FqchRJjLDj9un1OiU/GUKEKnErCVd9niDQbheXqOkPMBzNPQW2bTLqdIEhYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a54LNHzX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097A9606A327;
	Wed, 16 Dec 2026 16:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a54LNHzX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1889C1F00936;
	Wed, 16 Dec 2026 16:29:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438596;
	bh=k08DN9kIGworaDwkBdKB5L2mx+LtO3SLaVZ/Uwg8sEA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a54LNHzXrRdVlEeI4s6lrok1TC2UakUVLpYxIZZELj+rC10fxatbIGm0lJUIVd0nB
	 pRhQbMlKjcwjlRPma3PrLmFPLOXn1qTdxJrhwIcZlDU+1RVMnwFAbapUL0950QmPed
	 IB9BzsacqmBf1zz4it1O6B17eOduuJez8JS8DCdk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	stable <stable@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>
Subject: [PATCH 6.18 400/986] rust_binder: validate handle in get_node_info_from_ref()
Date: Wed, 16 Dec 2026 15:44:19 +0100
Message-ID: <20261216145338.759917526@linuxfoundation.org>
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

From: Alice Ryhl <aliceryhl@google.com>

commit f19e5829337a6fe5a7628581c70318997d82360d upstream.

When servicing BINDER_GET_NODE_INFO_FOR_REF, get_node_info_from_ref()
returns ENOENT for unknown handles and succeeds on handles that only
hold a weak reference. This diverges from C Binder, which requires a
strong reference and returns EINVAL in both cases. Thus, return EINVAL
for unknown or weak-only handles in get_node_info_from_ref().

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-756a00e6-8404-4b56-badf-e15ba0bd93a3
Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable <stable@kernel.org>
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
Link: https://patch.msgid.link/20261126-binder-node-info-ref-v1-1-efbc97174846@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/android/binder/process.rs |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1169,8 +1169,12 @@ impl Process {
 
         {
             let mut node_refs = self.node_refs.lock();
-            let node_info = node_refs.by_handle.get_mut(&out.handle).ok_or(ENOENT)?;
+            let node_info = node_refs.by_handle.get_mut(&out.handle).ok_or(EINVAL)?;
             let node_ref = node_info.node_ref();
+            if node_ref.get_count().0 == 0 {
+                binder_debug!(UserError, "tried to use weak ref as strong ref");
+                return Err(EINVAL);
+            }
             let owner_inner = node_ref.node.owner.inner.lock();
             node_ref.node.populate_counts(&mut out, &owner_inner);
         }



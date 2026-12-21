Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868611;
	b=FZzoLIHje6MephKrQhr0RFMVZgBiGWPAzxigLTDt3lb+psPoj9kKKiVOkY7O58e1yvaA
	 6gbIG9Gnsi04GdPVb8QbkthEhyLwf8mBZzt29VQiMLbZFQRIv8ba15sez3pQz7TOhbZdp
	 HvnCHyhC3axC1InFaiwPVPRlyT6+VLznQ8oDO5VTtLk2GeNnermxEEAZ0oJthC6Sgeo3F
	 9D8euC+OtcYEJN83g9FhZS3kjO0iYcSZ3ySKmAsUH4Q6l7l4v9Ff4n9gO9hHS78GuA/CP
	 SN9RIWsYvQvR5Yal8uUH8FXmXNJ0thS6KgMPwvNbWmRzv2eJhuTSlcWPQ2rIs6YDJgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868611;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fb7apmwnxN20XWg4Q9oAtIuZpzP4esw6LxCd9mhMaJI=;
	b=biQGpjI4OH7e3N6PBC81NZl95cXcxgKx1EolpDpZQTOBGrXtC0/QwhvLU6X6sQwXL4d7
	 7n2PDxfjUtKGLHyvhUBwgszd9GfZrbtBVKbzHiPkWso3HLh1Tfw/zbjEYyvUnfV3IUiOZ
	 0QVNplVUB0Zo4FeMIZxFf8ugWYyhPYAcO2JSzdWwqLJnQZZ79EkvTxtJV8vGVS5vqS4Zv
	 YR82/3JIvin6FPXhPsqPhMP2JrUnh7hdRSAZh+yQGdCbGNPc4v2OG6OdMSDsFn3cBAKWV
	 a4trleCQP98T98FD0Qn9cBFcdO73yg7FgE4r0xi/oeSzqwS86RHw9a39tx9Jho8s/SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sdDTuq98;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 929A0606A31A;
	Mon, 21 Dec 2026 15:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sdDTuq98
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEA521F000D9;
	Mon, 21 Dec 2026 15:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868611;
	bh=Fb7apmwnxN20XWg4Q9oAtIuZpzP4esw6LxCd9mhMaJI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sdDTuq98U3sdkIoM0a6lzXXJdzpysz5uOapDuQLNDS4P7bm3J5A9OSDJNOnUhtDCL
	 VQ7BIRpmds/7kMHvxV3opJZR45M5uKIJlWMK+dzRKxJpg48LgVxjZzAg6Erizs0eHp
	 cU18HpuKikU07s+1LGFFz9pzw2T3V7ZRrBSViKvU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 065/359] macvlan: drop the conntrack entry of source-mode clones to fix a double free
Date: Mon, 21 Dec 2026 16:49:25 +0100
Message-ID: <20261221155107.520286354@linuxfoundation.org>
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

From: Juan Agustin Niccolini <juanagusnicco@gmail.com>

commit 3b06e1686f150fe7dd68d44db88cb9fae805eb89 upstream.

macvlan_forward_source_one() hands a clone of each frame from a listed
source address to a source-mode macvlan device, while the original goes
on up the lower device. The clone keeps the original's conntrack entry.
That entry is still unconfirmed if tc act_ct attached it at the lower
device's ingress, or if the lower device is a bridge and conntrack ran
on the bridge for a frame to the host. netfilter treats an unconfirmed
entry as owned by a single skb: nf_ct_ext_add() moves its extension
area with krealloc() without any locking. When RPS processes the clone
on another CPU, the original and the clone can do this at the same
time, and the old area is freed twice:

  BUG: KASAN: double-free in krealloc_node_align_noprof+0x1c6/0x340
  Free of addr ff11000010c04200 by task macvlan_source_/215

An unprivileged user can trigger this from a user and network
namespace: RPS can be enabled there for new devices through
net.core.rps_default_mask, and an nftables "ct expectation" adds an
extension on both paths.

Fix this by dropping the clone's conntrack entry, as __dev_forward_skb()
does when macvlan forwards a frame between its own devices.

Fixes: 79cf79abce71 ("macvlan: add source mode")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Link: https://patch.msgid.link/20261204152345.9806-2-juanagusnicco@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/macvlan.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/net/macvlan.c
+++ b/drivers/net/macvlan.c
@@ -422,6 +422,7 @@ static void macvlan_forward_source_one(s
 		return;
 
 	len = nskb->len + ETH_HLEN;
+	nf_reset_ct(nskb);
 	nskb->dev = dev;
 
 	if (ether_addr_equal_64bits(eth_hdr(skb)->h_dest, dev->dev_addr))



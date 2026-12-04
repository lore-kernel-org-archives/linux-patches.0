Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381253;
	b=B2Bn6LXIYuiFQH4iGEov9MZTjGLClydrt+2uKc16s+CITIGCNtUJrZPoIygQ3iyx0zjI
	 cPTtpndm4VIiGq+HAl3PABgaaA4Kvs+vGNhdjiffX6AgI+pIhWJ7BAwDMRmZyxs6S7XQf
	 1Bi742jwUIOVIpuWF7zQdDRVqszLTMTksvNqKXPB4FH8AnOoJlXBQSVvyfK5EXwi6lDPl
	 ode9q7MJh7NuuOkfBl/PU34ZO5U/+Uae28aY6d6ay3sLH4HZFkYdI1Ds9ZsRKP5M6mQca
	 MvOTKn91eWAC7edUhJ7VSB5c9+OhQjMrjlWWJQ3BgKUiGyi5wJihCUPUaF7tEJe/7tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381253;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JjMvzuUwTzZ2CA/BG3VLFlc4xtmXZHKJO/+3E7kvBdc=;
	b=X48WslU2laN2kQs0iD8QVZHmSoL7DkNkjnvOwGCG9azvtpUE/glJRAlcKrmpIx7mNcZT
	 hNxtuQF2ef2OzHfCrPFDle/v/e/FntV3uX4RXrG8KIjDQKlk9S4r5drFWi7S+BlTWNB+c
	 C+6w74WbsZBYlTrQEPyWbz5IleOZQ/g4OIKAwXkUvHLoZ1UTrZswT3AOmYNQGHloA+0dM
	 Uo5jo7xJoiOsJTmooJ6JNOcm5g+0JcYJ4nUcZSwJ+fLr/kqdewagr7kcol5hWU+Pu25WC
	 F+1sDI2odhXIxX3EMfgbURqEMaxi8MKa/JJaaXNfO0BZzZ0YcK2/4utpRULpG5mv24g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EQEJKuPj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A653606A335;
	Fri,  4 Dec 2026 10:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EQEJKuPj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC9751F00931;
	Fri,  4 Dec 2026 10:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381253;
	bh=JjMvzuUwTzZ2CA/BG3VLFlc4xtmXZHKJO/+3E7kvBdc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EQEJKuPjbVxr3oGjsI8qEDgG1ctDIC0m8EapdthjkH2kx6+LG7RbIc116wP3h80OI
	 8jl98redfyQWQqFkH61uuzGfablz4Ax1Bc52VKTFTLpfn9iSEnoKGargLJcBUc3AG+
	 rNt94KSPJ8h48jbsTKAV7uOLX6xSMH2i1hJBtupg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	Aaron Conole <aconole@redhat.com>,
	Justin Iurman <justin.iurman@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 626/742] net: openvswitch: use skb_set_transport_header_careful() in parse_ipv6hdr()
Date: Fri,  4 Dec 2026 19:08:10 +0900
Message-ID: <20261204100651.732150848@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@kernel.org>

commit b9b77e2430032c21cc82b7da3a0bc0d8e74e6c26 upstream.

skb->transport_header is a 16-bit offset from skb->head, and U16_MAX is
reserved as the "not set" value. skb_set_transport_header() silently
truncates an offset that does not fit.

parse_ipv6hdr() stores the payload offset found by ipv6_find_hdr(),
which depends on the extension headers found in the packet. Should the
value be truncated, key_extract_l3l4() would parse the L4 header at the
wrong place.

Since commit 3744b0964d52 ("ipv6: Implement limits on extension header
parsing") a single chain is bounded to IP6_MAX_EXT_HDRS_CNT headers
(24576 bytes), so this needs a large skb->data - skb->head on top of it,
for instance after several nested decapsulations, each of them possibly
pulling its own extension header chain. No reproducer was written,
this is hardening.

Use skb_set_transport_header_careful() and return -EPROTO if the offset
can not be stored. As for other ipv6_find_hdr() failures, the caller
then sets the transport header to the network header and does not
parse L4. While at it, use payload_ofs directly, since
nh_ofs + nh_len == payload_ofs.

Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Ilya Maximets <i.maximets@ovn.org>
Reviewed-by: Aaron Conole <aconole@redhat.com>
Link: https://patch.msgid.link/20261113124625.4010206-4-edumazet@kernel.org
Reviewed-by: Justin Iurman <justin.iurman@gmail.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/openvswitch/flow.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/net/openvswitch/flow.c
+++ b/net/openvswitch/flow.c
@@ -439,7 +439,8 @@ static int parse_ipv6hdr(struct sk_buff
 		return -EPROTO;
 
 	nh_len = payload_ofs - nh_ofs;
-	skb_set_transport_header(skb, nh_ofs + nh_len);
+	if (unlikely(!skb_set_transport_header_careful(skb, payload_ofs)))
+		return -EPROTO;
 	key->ip.proto = nexthdr;
 	return nh_len;
 }



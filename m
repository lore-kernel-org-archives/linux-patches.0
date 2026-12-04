Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386861;
	b=Z22ZAs2/RzjpoAMKPU9ptaQ2j09R4pKpuUR7wGCbxybPKlH/8jKbg5DEQPKepfF+Igmg
	 8ZLd1B8Z28zDIC1O+2s6IeieAto3BGLk+jeEb29dSWzrvp7+dp5KwmcYOy3U1jSW3cqsQ
	 JhlYdbaA7hFLHxSdW8syUzwNuceIGWqf64K8IMhsAG2Ls3F1MsyLUCUuw0XXxMBsGNmh3
	 IKXDsNHBkruHDvx3g+svFw3hxcC5OvnqV/vt5veACSXyNgcSufmZPLsG4sTkk/fLggyNh
	 ZBFPTsJul5sVOLWrkRBrWrBlwQMcGuVW7lEEmqkanO30YEkQra+usTx40qRK1Zw+7SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NOdTbfuKNhEAcBwo9gHGoPBwV6vMD5JAbKKZauMndgI=;
	b=ra5+HB0hpzckkha5Ph9XWG/MxxhHcZtfnMBHatcABbUuhDpN0fRKsPTEH/TO3kPyCwdR
	 cyTWYT14tGBNqkxWOeTSDEN8xjmI1gWF3gsmuXFMYq1+nMoVYLb3N2Q2KO98tjxb01TNp
	 I7zAjZhSG3sgUl/hO0L5UQ63ckRICkC4jymWWHqC1h+z27VjrCRh5ilpRY+GSUOqgt0xh
	 YUkva8gqlnnmrSfo468Jr9DYYBszhwraeGxXgeT4998WukeVdcZDll/EFdliWfW2X8IRi
	 56HiuwFHrZix10OheV0JfhRKF8UWyW7vs4GfVKyqvz4x7KGy6isxXUsQeflXsA3nNYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="mBI/FrK5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFAF606A322;
	Fri,  4 Dec 2026 12:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mBI/FrK5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 990D51F000C2;
	Fri,  4 Dec 2026 12:21:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386861;
	bh=NOdTbfuKNhEAcBwo9gHGoPBwV6vMD5JAbKKZauMndgI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mBI/FrK53gTSu86Rk9Ol4R7g/h38qnMbFbmybZXaST0OMcde7wyx2rhoukoeZI8G7
	 PMXLbRemGDyNyr+PW2u2zLJPCYH0LmetzeleZ1lkJRh9ngkumtJFsgs70uy90WvX2A
	 UVgGuQO0HorgIiSBolPRG3o1NogE/UXwVPMTrLqI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xu Rao <raoxu@uniontech.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.6 1144/1167] vhost/net: Fix receive queue test in busy poll
Date: Fri,  4 Dec 2026 19:09:31 +0900
Message-ID: <20261204100731.984935649@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Xu Rao <raoxu@uniontech.com>

commit cdf84b850584574fc81bd80990d3bf1cf81b6a00 upstream.

sock_has_rx_data() returns a positive value when receive data is
available. For sockets without a peek_len() callback, however, its
fallback returns skb_queue_empty(), which has the opposite meaning.

An AF_PACKET SOCK_RAW socket is accepted by get_raw_socket() as a
vhost-net backend, and its socket operations do not provide peek_len().
With busy polling enabled for this backend, an empty receive queue is
treated as ready and a nonempty queue as not ready. This can make
vhost_net_busy_poll() stop polling prematurely or fail to stop for
queued receive data, and invert its receive-side scheduling decision.
TUN and TAP backends provide peek_len() and are unaffected.

Negate skb_queue_empty() so the fallback matches the callback and the
readiness checks in vhost_net_busy_poll().

The issue was found during AI-assisted code review. The helper's
incorrect result was confirmed on x86_64 running 6.6.0-amd64-desktop
using a temporary diagnostic module containing the original and fixed
helpers. An AF_PACKET SOCK_RAW socket, without PACKET_RX_RING, was
bound to loopback in a private network namespace. Across three cycles
of sending and receiving a 60-byte frame, the original helper returned
1 for an empty queue and 0 for a queued frame. The fixed helper returned
0 and 1 respectively, matching socket readability in all nine checks.
This tests helper copies on real sockets, not the running vhost-net
busy-poll path; the vhost-net module was not replaced.

The patched drivers/vhost/net.o was also build-tested on the net tree
with x86_64 GCC 12.3 and W=1 under allmodconfig and allyesconfig.
No end-to-end vhost tests or kernel selftests were run.

Fixes: 1576d9860599 ("tun: switch to use skb array for tx")
Cc: stable@vger.kernel.org
Signed-off-by: Xu Rao <raoxu@uniontech.com>
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Link: https://patch.msgid.link/1B3A1B72438119BC+20261120033824.681219-1-raoxu@uniontech.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/vhost/net.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -516,7 +516,7 @@ static int sock_has_rx_data(struct socke
 	if (sock->ops->peek_len)
 		return sock->ops->peek_len(sock);
 
-	return skb_queue_empty(&sock->sk->sk_receive_queue);
+	return !skb_queue_empty(&sock->sk->sk_receive_queue);
 }
 
 static void vhost_net_busy_poll_try_queue(struct vhost_net *net,



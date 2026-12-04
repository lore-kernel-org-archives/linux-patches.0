Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384217;
	b=rkNf7AjbNuWLg/DjnJIfiaxMcKUds0KqnfF+klgQ3Tt3ow1NRUIVLps/MjAPoEUfymyW
	 RwYPkMrPRReC9KTuXlV6WfbmUu64FT94eW/xV71FE14r2EPPYzIUCBDOyu/gua682shdx
	 +cDkNsPwc4LMc57FcBkhhDeQ+OZbrXgn8DFjLvvN2N1z9E6U33wX03av13s0aRtwZfDfc
	 rZCncmRUETq6BBJyTh67aSmus7BBuEtrMKsXph6f+0HsyBDOPr0isdniemtctiRF5mBZe
	 HJgkqhdCgDt2cTq6fu9uYH6eIL0dsJHK0ke/yT+RZBmbi9WOoJest1pDbYi81muTkgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384217;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O7j1J7wtOWU82xDo1/HVVOSV1wADuhTJo2ia+sRIH4A=;
	b=yJ5cmcH10GlKqhemdOcKv2C+/764l0vg4J6ST6/Z9xIw1C3hG/JrDkNqjD6DzKSRxAMr
	 TLk9DRRj9MjVLYEPFX4RkRifSM0bXW98afZR+2rRM8TIgDfPHzNUnem/o0UjuYioOjhfX
	 xAk50JoSiOtjGg1LXQvg5Bd5/jlsbLxoBiHiVJaH1Hy8EKpHav+RU7VHKkUun5sinMdct
	 fY+w1rDsVaQvQ0yMc2h1n+risJgPAD203R5nllLNzBVoswpxdPYDuN+Th1m1kGAyqqP6D
	 2r0ZnKQcZJgAmhN0pPgIIz0qG8FnTmrf1iTc3umhDX/c8ehUm8f2uy9J08A634SjXkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dDguRzGy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFEE606A322;
	Fri,  4 Dec 2026 11:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dDguRzGy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1AE71F000C2;
	Fri,  4 Dec 2026 11:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384217;
	bh=O7j1J7wtOWU82xDo1/HVVOSV1wADuhTJo2ia+sRIH4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dDguRzGyq4K+mkpbTng+TjgadjCp5MgzJ7EaFdmhvTfk+Yg/Crb0eJhLaJT1kdKkE
	 G+ZPVWjVbrvAWfx98dGlfaVjAwipQIPSVCuEGbLDpxOv/VAGAPJwkwtPw1HNovBvc8
	 tVgqnbTYw7GhHjFKEp7dFHp++KaSMlaPLj1dHWAI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bernard Pidoux <bernard.f6bvp@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 505/555] netrom: clear the choke flag on frames sent again
Date: Fri,  4 Dec 2026 19:09:08 +0900
Message-ID: <20261204100628.139676676@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Bernard Pidoux <bernard.f6bvp@gmail.com>

nr_send_iframe() and nr_send_nak_frame() set NR_CHOKE_FLAG in the
transport header when we are busy, but never clear it. Both work on a
clone of the frame kept on the ack queue, so the flag lands in the data
shared with that frame and stays there.

When such a frame is sent again, on T1 or after a NAK, it still carries
the choke flag although we are no longer busy. The peer then stops
sending to us again, until its own T4 runs out (180 s by default) or
until we send something else.

Set or clear the flag on every send, as is already done for N(S) and
N(R). The copy that goes on the air is made by nr_route_frame() or
nr_loopback_queue(), so no frame in flight shares the data.

Tested on two QEMU guests (6.12.94, KASAN, lockdep) linked by KISS: A
speaks NET/ROM itself and fills the receive buffer of a socket on B, B
sends m1 while busy, then reads its data; m1 is sent again on T1 and
after a NAK.

  before: m1 sent again twice, both times with the choke flag
  after:  m1 sent again twice, without the choke flag

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Bernard Pidoux <bernard.f6bvp@gmail.com>
Assisted-by: Claude:claude-opus-5-5
(cherry picked from commit af2fe5949ad00457409fc61041feed48b3194896)
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netrom/nr_out.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/netrom/nr_out.c b/net/netrom/nr_out.c
index 1c6b4386c86b4..d692cf8278243 100644
--- a/net/netrom/nr_out.c
+++ b/net/netrom/nr_out.c
@@ -105,8 +105,16 @@ static void nr_send_iframe(struct sock *sk, struct sk_buff *skb)
 	skb->data[2] = nr->vs;
 	skb->data[3] = nr->vr;
 
+	/*
+	 * skb is a clone: its data is shared with the frame kept on the
+	 * ack queue, which is sent again on T1 or a NAK. Set or clear the
+	 * choke flag on every send, so that a frame first sent while we
+	 * were busy does not carry the flag on every later copy.
+	 */
 	if (nr->condition & NR_COND_OWN_RX_BUSY)
 		skb->data[4] |= NR_CHOKE_FLAG;
+	else
+		skb->data[4] &= ~NR_CHOKE_FLAG;
 
 	nr_start_idletimer(sk);
 
@@ -129,6 +137,8 @@ void nr_send_nak_frame(struct sock *sk)
 
 	if (nr->condition & NR_COND_OWN_RX_BUSY)
 		skbn->data[4] |= NR_CHOKE_FLAG;
+	else
+		skbn->data[4] &= ~NR_CHOKE_FLAG;
 
 	nr_transmit_buffer(sk, skbn);
 
-- 
2.53.0




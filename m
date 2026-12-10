Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915359;
	b=nPxaph0FmQqXYxu/Ijo/0AUe3W1zNtMjBjq24kPhowwyQi/UwgrUKhme3j7KkvDF3Alk
	 i7S/cJ3zQG9ntBDfed+wnX/aXgP5GI/X5yPscCgL6AJnd1dF5SYFcC8NziDqPXjTYd99i
	 m/OxEUM568JVc7Ux0nK2PnPmnZusQI3VxBEfbyVEBTOv44j1Tqya01wX/W6GV/66UhxQQ
	 asmo/xMoScrIlFenp6h4RzSxjIUhGyemMtneNghuHn8Ltp560xvm6q9KCoeZYUTj8pFuh
	 uxb5fohuag2PFfZmYX44JEAvNu2oczvkttc+ZPb+FfBEfZsi2l0AdiNQH9PoPkTikqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915359;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x0Kg5+2EuJNtzkm0/By8sItEVeZJL2Khz2MxfOvwKpU=;
	b=5pu3WTWy0WFQw3rTuWr9OtQsgtd1LCyYy2gkbCortXQTWqoMgGYjNDL4tN4G2zczn1rG
	 msXQamUmcoQt72uctp6dtLuSA8s6azy5YIgbAAqj6UmsAy+W1nFE54H94TbKMyOOvOnXn
	 hMa/t5XCJiTEtjetvNCWC+SJvFDKvDXoFt8s+dXIAK+kylSmqpF9MUo62e6Pvupo+G2dy
	 t1JOVMN/TkYf4hUtGqE5wCgMnj3wjII/7NWAq/2BoxnNxDd/kxGGOIkv2NCpVzLss4tcp
	 IPKiaagkqOg2oQ9faN7b4fEfxFs/zGfr/NkJ/LAK19jcltCfYbvW/LZr46uqDF4A6bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A0rJQcE3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41384606A31A;
	Thu, 10 Dec 2026 15:09:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A0rJQcE3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91E1E1F0092B;
	Thu, 10 Dec 2026 15:09:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915359;
	bh=x0Kg5+2EuJNtzkm0/By8sItEVeZJL2Khz2MxfOvwKpU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A0rJQcE3XHDvuhjf05tfQcN8RfYNyLbWMXobhzBHQ8tNny/t3DvrmZEQZ6N3K/xqo
	 nZwrm3EsuBZyAKbr0sMtziLFxqPdj41qBifHE2RoSEo6VleG9Hpqpl98BkBn+TStWw
	 nm51W1JV4NVdRjG7oJhC9im52chFqkwEEK/GHS+Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Quanye Yang <quanyeyang@proton.me>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.12 558/592] mptcp: push pending data after a sendmsg copy fault
Date: Thu, 10 Dec 2026 14:40:29 +0100
Message-ID: <20261210134046.307651616@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Quanye Yang <quanyeyang@proton.me>

commit 68f465e3d9ce46bf78c8543aadf147eefa9f9cf4 upstream.

mptcp_sendmsg() copies into the msk write queue first, then
__mptcp_push_pending() on the success path. tcp_sendmsg_locked()
does the opposite: its do_error path jumps to out, and out
calls tcp_push() when copied > 0.

A later iovec fault (copy_from_iter / -EFAULT) after a successful
iteration therefore returns the partial byte count but leaves the
already-queued dfrag on rtx_queue. No subflow packet is sent, no
retransmission timer is armed, and DATA_FIN stays blocked on
first_pending.

Push in do_error when copied is already non-zero. Do not move
the push to out: copied is a size_t, and sk_stream_error()
stores a negative errno there.

The issue was spot by Sashiko, but easy to reproduce with Packetdrill:

  writev(4, [{..., 32728}, {NULL, 4096}], 2) = 32728

Fixes: d9ca1de8c0cd ("mptcp: move page frag allocation in mptcp_sendmsg()")
Cc: stable@vger.kernel.org
Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/640
Signed-off-by: Quanye Yang <quanyeyang@proton.me>
Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Fixes: d9ca1de8c0cd ("mptcp: move page frag allocation in mptcp_sendmsg()")
Link: https://patch.msgid.link/20261116-net-mptcp-misc-fixes-7-4-rc4-v1-2-bf7656de653e@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/protocol.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2024,8 +2024,10 @@ out:
 	return copied;
 
 do_error:
-	if (copied)
+	if (copied) {
+		__mptcp_push_pending(sk, msg->msg_flags);
 		goto out;
+	}
 
 	copied = sk_stream_error(sk, msg->msg_flags, ret);
 	goto out;



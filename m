Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911442;
	b=OYO2czHPxjH8NhGUu/9ZjEHjX8rwVSjFrd5sllMJN8snCctCTQj8rxZJdvlI6DQ+jyXV
	 d6kO2tZuiSY5lc+MWrCIfrwa5Fv12OFY+jW10E+BcxzpYgVCwxz3lgka0t3jxIskFgu76
	 UAljly0010/e6RUk0JrhuN6ygh3b3WE73DKsI7MVvszVk5hzp70xETYz0YdomNCY0ehHl
	 iEy3GomOvIj7N5DSn2xtgCyAx8P/JojELBwvMlc0AozwXcGSW8QPjfcW4ElehYH5gSQKj
	 awQrC3MStWEAnnjZ9Jkr7rSeSGjIxBfQXfpnld5C5Ih1r73G4acvyr3fKr+WmWhCpdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911442;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HNCvQzFkiOht4vhWYrtLFRWeMUqhY4RL1YWFyn/WRVM=;
	b=cSnjspF+NBMjKW4HOUJksc/wbA7gni7l8Dja4ikLOEJFNz4HYxWMBfAWSU679rpfxVEz
	 x10FXVG8QJ519z4W5VAbQz3IMS9JW1FBto6upF/KOyPdZ3fVdR6f8dUQUmRVCDMsZqW08
	 hTSbfGDmfilNLr+0eSomzOfwxvawRsaAemGnFdgaqiBM91Td/ID3q4IIvR929/bpyHL+r
	 EcthPJIRzMCJzHmyyAdsXsCT0bT9nHfnawThYfxRIavlXlVQwYlV9KAghhf7+/RmIbaYs
	 uIcXn/bGTE8Wmkyffmw2g+8FwWpz/e5NbpPuNb/HiT8NeDcRFwibtjlXF7RzWimebPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="iN/4mxxp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C1B606A327;
	Thu, 10 Dec 2026 14:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iN/4mxxp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C33191F00A06;
	Thu, 10 Dec 2026 14:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911442;
	bh=HNCvQzFkiOht4vhWYrtLFRWeMUqhY4RL1YWFyn/WRVM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iN/4mxxp6xZmOQYhCxgsvEapkg0/XKb+8VwRRzWLpqAbrvLluCDs01t1NE0Wzb1Q0
	 lugDhVXEAZPEHs4/ie4G5NaIpbf/TuU+vXeLBKkSYFoeXmqv1hA0HTyZLdYv4HRq3A
	 eFsV7GddEPB1VQ9jub9V4v0WZWneIyYoAW5PAies=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Quanye Yang <quanyeyang@proton.me>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 7.3 467/509] mptcp: push pending data after a sendmsg copy fault
Date: Thu, 10 Dec 2026 14:40:14 +0100
Message-ID: <20261210134035.734326312@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -2130,8 +2130,10 @@ out:
 	return copied;
 
 do_error:
-	if (copied)
+	if (copied) {
+		__mptcp_push_pending(sk, msg->msg_flags);
 		goto out;
+	}
 
 	copied = sk_stream_error(sk, msg->msg_flags, ret);
 	goto out;



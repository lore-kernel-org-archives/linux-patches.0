Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389588;
	b=bW/Rl7/QNoidvVuuwj1UoSIn19cMIlBb13eMTouryDIhGfKMDOgNMBgvsCmrKIkZkiAs
	 gMiApGTJRX4xX/zSL84r8awWUTQxSw8Aq4YtUzBC6+Wd9TGPM3x+L1mNE6gzD4TIH89bJ
	 ahH+VgVUIAEhcheUpZTcGvFoJwr9sC1UNjyw4p9cReOl9tya0b4z1v03E5H1gKEdPi906
	 zHZJgyJOd2fIuBoRgVS3JLd4mazGyncseP6J3VdsDI67zImlxvy92JAB3TnxjxPp/WpOK
	 mxT6kguzvbJm7uSvsTphWHW3OGKDeVVT92A/IAqIvzkId5GQDFJMNH+PjuJRc0QHYIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389588;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0QGoWdUH4C4rYqTHwdN0zydo9Sn21Hx3spmibPJcz4Y=;
	b=iycc7AB05NDqAlC0MuITmtl80tE4IC+sUPN9SM2UtA6+e3MhvT4yT1jr+O3XLfPGCM5J
	 P+CkK5FPxZL3J9thPXSYVX189Lzgo9QcSCcAmt4YTZySC5CMximgtQUQbjegZf1uqlOJw
	 f9yYmuzBLbtL2wcgRqkvNJIc3IRZiEG6Y/d+KXanbNWXgHq2dnTAxngxkYwoR6WTt8dh7
	 c4PdK6dTU67R8IIXdKTkkRTOwFG/UpovJw+JukIvFfbnyOgNg153pFrehSQ186m55SmmL
	 vXLwBV+nFVFIHhSt5MU3DlBx1aIs4kK/R18QzmxxSlddTQ/rVO6q2wioNOEa0UB5hbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uwAC0rsv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D92BC606A322;
	Fri,  4 Dec 2026 13:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uwAC0rsv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5248C1F00897;
	Fri,  4 Dec 2026 13:06:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389588;
	bh=0QGoWdUH4C4rYqTHwdN0zydo9Sn21Hx3spmibPJcz4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uwAC0rsvNUWBCOimoM6T/Vas8aAaEvWvvEVIUJMR1WUwwONVsRgmIEAwST5ZjYQ74
	 JXm0HIpiyMeli33NakqaxT9TPc+MjuUOSw/8cJOsMRSUNiZC2OMzDBv3HX9N8/vdMO
	 NqKhNMWZELm8u5Wnpb4hSsay5yknwY574ggMsR7Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nathan Chancellor <nathan@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 1050/1059] mptcp: Avoid unsequenced accesses to jiffies in mptcp_reset_tout_timer()
Date: Fri,  4 Dec 2026 19:09:41 +0900
Message-ID: <20261204100711.161778940@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Nathan Chancellor <nathan@kernel.org>

commit 728a2abd15a767f662a44030931ea7b2959b4e88 upstream.

After a recent improvement in clang to warn on unsequenced accesses to
volatile variables [1], an instance appears in mptcp_reset_tout_timer(),
which can break the build with CONFIG_WERROR=y / W=e:

  net/mptcp/protocol.c:3044:20: error: unsequenced accesses to volatile qualified 'jiffies' [-Werror,-Wunsequenced]
   3044 |                         tcp_jiffies32 + jiffies + mptcp_close_timeout(sk);
        |                         ~~~~~~~~~~~~~   ^

Per C11 5.1.2.3.2, accessing a volatile object is a side effect. Per C11
6.5.2, unsequenced side effects on the same scalar object are undefined
behavior. Per C11 6.5.3, unless otherwise specified, side effects and
value computations of subexpressions are unsequenced within expressions.

Add an explicit sequence point by splitting the addition expression in
half, eliminating the undefined behavior and clearing up the warning.

Cc: stable@vger.kernel.org
Fixes: 76a13b315709 ("mptcp: invoke MP_FAIL response when needed")
Closes: https://github.com/ClangBuiltLinux/linux/issues/2193
Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74750637fc82dfcc423 [1]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261114-mptcp-wunsequenced-v1-1-707a73a6c172@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[nathan: Fix conflict in older trees]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/protocol.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 9bdfcbaacb59a..9cc8b988788f5 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2784,7 +2784,8 @@ void mptcp_reset_tout_timer(struct mptcp_sock *msk, unsigned long fail_tout)
 		return;
 
 	close_timeout = (unsigned long)inet_csk(sk)->icsk_mtup.probe_timestamp -
-			tcp_jiffies32 + jiffies + TCP_TIMEWAIT_LEN;
+			tcp_jiffies32;
+	close_timeout += jiffies + TCP_TIMEWAIT_LEN;
 
 	/* the close timeout takes precedence on the fail one, and here at least one of
 	 * them is active
-- 
2.53.0




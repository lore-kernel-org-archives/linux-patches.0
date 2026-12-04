Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389603;
	b=b997zUjd1gBZ8jhSP3dh9c2nddlLLsDvzLwDXtYVI5KCm6b3U/uOmZj0srRx2gW4GJJI
	 wSP0itqCedwIo+uISDSeT/NzMhfYqZ/DGkPQk6i8d+3lJm98cjSS3rKNmn9K/Hmd20ub9
	 fMw4Tkw11ZEWWz/NX6dbl0OKztKhfb7+XcXPIlZSrqWVhK4TNezBnRJ8AXNVIh34YBaOF
	 r4y7y0UxYcsf//xdPCSN45a0VBnXoT/6edKSAP0qx5oHvad36eXNUm2rLmKBVdICScoLX
	 9+3t5tDY4ClEIj/4gf0A9Oza9P9qR8NQSYWFcIONe2InOySp2NlN7xXj8KnaFcOtTMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DpJwHwPU/oWMWn9h9IkWV8lsQWG6NxZFzgwFRaM0JXQ=;
	b=ogLd208MPiKhqOnbi3x+nLwyNIOYv7iPX4I9YgtJFyEnKtb3GARYUuMfKwly6IrRJ4fB
	 tqN6P8Goj8cJ2N5fObsgUAkWi90Z0kdIYreuF0R67Zu0BNmo0Ofjp7LSmwcIbgkYyExcD
	 WZgctAa077uekK+rAS5fCYyU4qY71ybXnD3sxDQcVTXABfinXILVod59Ke9lDLPCOmHhz
	 KUB41ixVnMOVNj0vxnlbijuORvSY3nDMzWtvkf4tTMxvr83j16eCR0yk1Z3ZMpBGSIEK7
	 Eg+XRhX/+Q74nuGCy21k5H+Ctgjyqbgkh9JYtXT+WnE+pJ01SxMXl1nvy90nZh0cBKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KAPM00F1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75715606A322;
	Fri,  4 Dec 2026 13:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KAPM00F1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E30B91F000CE;
	Fri,  4 Dec 2026 13:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389603;
	bh=DpJwHwPU/oWMWn9h9IkWV8lsQWG6NxZFzgwFRaM0JXQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KAPM00F1mz708mQw821JNbFPcrHkMnQ6npIg4g4eCYWylHu04zevF2M69IsDRGtts
	 puOJAiWOQteJnlBRghjrNIq6hZqP45cBo/L+jGHYLCMU1YpaeAWkLi7cVlUO2/ARZP
	 I6p5prUofmDYWyfQrxOwCIHek0LB5Rszc02jka8E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jaewon Jung <jaewon8868@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.1 1020/1059] tracing: Avoid undefined shifts for zero histogram map size
Date: Fri,  4 Dec 2026 19:09:11 +0900
Message-ID: <20261204100710.396576276@linuxfoundation.org>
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

From: Jaewon Jung <jaewon8868@gmail.com>

commit cae7fb0d853eff05c70b08ef9e7ecb18867f8945 upstream.

Reject size=0 before calling roundup_pow_of_two().

include/linux/log2.h documents roundup_pow_of_two() as:

  - the result is undefined when n == 0

With CONFIG_UBSAN_SHIFT=y, a size=0 histogram trigger reports:

  UBSAN: shift-out-of-bounds in include/linux/log2.h
  shift exponent 64 is too large for 64-bit type 'long unsigned int'

Tested on x86_64 QEMU: size=0 is rejected without UBSAN warnings,
and the histogram modifier and parser tests pass.

Fixes: 7ef224d1d0e3 ("tracing: Add 'hist' event trigger command")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261028074610.2212374-1-jaewon8868@gmail.com
Signed-off-by: Jaewon Jung <jaewon8868@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_events_hist.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -1404,6 +1404,11 @@ static int parse_map_size(char *str)
 	if (ret)
 		goto out;
 
+	if (!size) {
+		ret = -EINVAL;
+		goto out;
+	}
+
 	map_bits = ilog2(roundup_pow_of_two(size));
 	if (map_bits < TRACING_MAP_BITS_MIN ||
 	    map_bits > TRACING_MAP_BITS_MAX)



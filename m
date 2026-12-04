Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386824;
	b=RohyGLc5baEczBjagZDGk0y9P3mrnP7GicnySEy1NQxXlGnkJqZg/GuSiVp19lQm3CMP
	 zSWXwqmjOjPsSopDh4nTMsGjE/FtAukMPpPmcY+7qBfsC8bVZI53HzhZLeruiqOj7GAt7
	 /Ygh3ZPZDXjg2pEeHnxBNRMD/JMpMnqmmLoD/T9vzTxkJLMTs2lfP5iBzaYC1nrgAJd8x
	 YPGRE+AwKTw5+NVxAsxDB7J6vWd98/9jnV9JGaxeV7SpZqCxHUQnx/NzC+xf7YKBHoC3o
	 CTNvWls0KzbsiftB5z+xT1G6EURIWjkk43c4ciWeqKiZjIwxg+skE3hhu+uayomM6bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386824;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WH6SHJYkgxbmORBDkm5t7TeUTc7df9Ns9L/0HUOnXfo=;
	b=akC+6Ie70/OpEQCm410FCi3NEbEmPQ9ov/NN7Haf4F+PePZI7xYg0dpHDcOwp8eLwlbl
	 mb82Ii8qgyO7iZUdfoUU3SBXXSTYpIz6jfDsjsOJnQHFv84vrSt1ljL7ruWKo/yMROxRh
	 sfigrLHZEsTVcg1f8GyMjhxTglNPnNVKJzUVqvX3HMLELb/PPSYcd4q/g2aI7UZhqm36V
	 QlUc1KlCMsSTFa2y/g63V5fc32RkJCRUP9T4od5JLXNH6WgP6+baSYFBXxmHSKrcGMCPW
	 jOsHN5usFAmrPKwS8gM3RfyOI0XbjFPtR554Wo98emiNMgpvWxFGwT3BW+m68Bqa9Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dQdt2dQ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E9D606A322;
	Fri,  4 Dec 2026 12:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dQdt2dQ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 663041F000C2;
	Fri,  4 Dec 2026 12:20:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386823;
	bh=WH6SHJYkgxbmORBDkm5t7TeUTc7df9Ns9L/0HUOnXfo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dQdt2dQ1DoK40/DBmlXIYYxVSW2VqO1x31JVUnWEiT7Lxhacm8DwZrVCc0btRhO3K
	 FbupvFcmTgYcIsMdP1K5TAq3lAIQyehdI9F8e0M5fPc1MGlP4DC71PNKJRRk6Mf8lJ
	 Jp5VY09u6zJttFVqfXeeiMcvxCeWfZDfGYR1lwqM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jaewon Jung <jaewon8868@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.6 1130/1167] tracing: Avoid undefined shifts for zero histogram map size
Date: Fri,  4 Dec 2026 19:09:17 +0900
Message-ID: <20261204100731.619872285@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1414,6 +1414,11 @@ static int parse_map_size(char *str)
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



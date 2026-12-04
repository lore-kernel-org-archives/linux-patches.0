Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388356;
	b=Vp1OHUmk6iya6kO1Aarky6hZkJ6Fpc/VFWefybhL8AQQKN8otmZ3XtXw5X9fOcmbFi5v
	 kF6X0BK3gdVyRVSn9d+s5mBw81jRYn0xmhYXbFiMPofmRYxYfopBdhq+9oS+a04pUv7wr
	 kCnxWUhpAPRzq1ATFG4+FN4ILrdp9PvDEb+KpGceVS9Jly8rI8yNMTMR/EdG71CMjNXj/
	 P49X9Zhv/4ZlWsjN02h56KedSkrCfAQNXj/UY9F34mlA147WS1fsvOuI6q40vBmwdKX0l
	 /I7ZrqC5hKe4LTP52n5TNtK7mLy/BfzafbyNghNHoBi8IuUMPv59wkwWtu117ngGLyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388356;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kp73IbkFCKrp9e0h/P2tQNGcCbASmLQ8tVP3gTp6WDI=;
	b=aDFt3OhUZfKfzcxTEXAisgBhiDijrgFFG0v23xavbXTvbv1CbdYag5DWtYqCagxXYFIo
	 jwv7gpcYL2KG/JdNVZunfpU8uBuhho8yw6yRdZyUXxYFXzvAd6ir7L3Lm2iYUjSd5bpZo
	 A0zdWk5N1Wv/5TVy85g6JB142yfaqmAJzna01zGZ2nSP8tgAWFiiOOlSWtk6DflbLF1Rs
	 t90JxyLUbQz3efP6hIVUX91pV5Tt1+D8W6pjx+HY16VeyDemcQifWllFi/z+99jqEeHfS
	 LjlmBBSFyzC6gu5sg9fj/qflxohNFHQ8TFpXVWiEfw8X6pYTEFROm7cIUqcl6l6g4TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BTY9ncZk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4603E606A32F;
	Fri,  4 Dec 2026 12:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BTY9ncZk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E76B1F00937;
	Fri,  4 Dec 2026 12:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388356;
	bh=Kp73IbkFCKrp9e0h/P2tQNGcCbASmLQ8tVP3gTp6WDI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BTY9ncZkKX3zvVY+nqMMGv5IBQtw3GIfkojfVoVkng2c0eEkFGPerhoeHDmixC5l7
	 lsHL12YKMIb6ZNbBbXwopp+Li7TKwh9M2xZx0NLMXMAVjuZ64G0mR8jsh9nlEuSjz4
	 Pfapk5qE97DO4632lOoiHn9+6MyuMyOuYNjYFjn8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.1 0542/1059] tracing/eprobe: Fix 1-byte signed field fetch in get_event_field()
Date: Fri,  4 Dec 2026 19:01:13 +0900
Message-ID: <20261204100658.240957135@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

commit a0f836eea463d4c468edb58eedb03911c9c0791d upstream.

Because the kernel is built with -funsigned-char, plain 'char' is
unsigned on all architectures. Reading 1-byte signed trace event fields
via *(char *)addr in get_event_field() therefore zero-extends instead of
sign-extending negative s8 values.

Use explicit fixed-width integer types (s8/u8, s16/u16, s32/u32) when
reading event fields.

Link: https://lore.kernel.org/all/179455852542.403392.15666310371702309464.stgit@devnote2/

Fixes: 7491e2c44278 ("tracing: Add a probe that attaches to trace events")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_eprobe.c |   12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

--- a/kernel/trace/trace_eprobe.c
+++ b/kernel/trace/trace_eprobe.c
@@ -353,21 +353,21 @@ static unsigned long get_event_field(str
 	switch (field->size) {
 	case 1:
 		if (field->is_signed)
-			val = *(char *)addr;
+			val = *(s8 *)addr;
 		else
-			val = *(unsigned char *)addr;
+			val = *(u8 *)addr;
 		break;
 	case 2:
 		if (field->is_signed)
-			val = *(short *)addr;
+			val = *(s16 *)addr;
 		else
-			val = *(unsigned short *)addr;
+			val = *(u16 *)addr;
 		break;
 	case 4:
 		if (field->is_signed)
-			val = *(int *)addr;
+			val = *(s32 *)addr;
 		else
-			val = *(unsigned int *)addr;
+			val = *(u32 *)addr;
 		break;
 	default:
 		if (field->is_signed)



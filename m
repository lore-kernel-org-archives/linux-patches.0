Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385478;
	b=hU5S1COhEaeOCM7QUyD0PMk+nHn0IcXBEyodr/WckS3gQIWiYcEm90TgmDFJ2WpE9XdE
	 WZxMM7XsgI+v/lngkEoii8iL6eM396hkGQMtxK4eI193Qb7ZJUOi2yPzaE84OYxKACaPv
	 2/LSmKTZGzej+y26K+ikXK0IQG8v0NHNJN1+O3wVscwIraOhsb1i2oKYlmhKb7TqHdDWX
	 FFw6fgmLSwcKIZv/XeuIKKtZ7cADl9ECvKAYwVRKd2Tx+m93vP2Rerf+lHIn+Oyn25W/j
	 FcUQEo0guWDNbb/FwHmy+jpLAbdRMScuVv1R0XB+VuEXlViwhO98uqOMkt2TJE6yomA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385478;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PaKy/K1LWHTQ1QQrvrvYL0AOQiwxmoPUR2+3Jg9xONw=;
	b=p9skcQdHuUEkRRiOJMCt7e32FjVtTgXP3VzJG8bJc5SzVaTWgBAiFOpgyalEdK4bEg0S
	 4+rzMDefIKIUVa/Ft022t9Z9ylw+JC6DEcU4V2Y9Vuo3HdfZfg6cb7NoCswSFa4Unu3q3
	 UpFzIdX5Em+uAeSjTVV/s1h3h8cj1KQgg0CTByQBMTC8MWkL7ALC55YNx99EMx3cgLYLx
	 lU4KqxTHioNjxYiQBzOxPZ8KAczHWbOtYahMkUBdnJqq4LOH8ZcNu0HiWXWuqaX56+jua
	 UPsgtfbtaFSif0ehCoyR4yMn+bRF9ae/cFdiVM6uutQswNYchO1yicPC9lcGH3gpqRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qizmrPHN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF669606A32D;
	Fri,  4 Dec 2026 11:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qizmrPHN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32E0B1F00937;
	Fri,  4 Dec 2026 11:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385478;
	bh=PaKy/K1LWHTQ1QQrvrvYL0AOQiwxmoPUR2+3Jg9xONw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qizmrPHNP196cZmC44WXEEF7jAMzTsxsm0tyJ/2CheMKrYYTnk1CMdLf8uZOVGhc8
	 Svz6uZtNLaQbSyAkRzOab+BI9iv5yhO/cNsqmJDPeJqw4knW8T6gEJJGiLa7OuKMEq
	 CFm4b6JkZ/AtXnCk2lBklwO7Z6bKd4q1KdkWUIE0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.6 0571/1167] tracing/eprobe: Fix 1-byte signed field fetch in get_event_field()
Date: Fri,  4 Dec 2026 18:59:58 +0900
Message-ID: <20261204100716.924816578@linuxfoundation.org>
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
@@ -327,21 +327,21 @@ get_event_field(struct fetch_insn *code,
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



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387826;
	b=nXCI9zS5BYm4hnVsGaTgy4CCSOGdDLL+EuLUg9VN93VWGpTGd2ReFquKhNKwKAVNlinz
	 z3sXWLQj/v0ZRDw9qy1y/CzdJTTttLG8wkcpt7FqZ9Fm86Dgtlgy6AfC3KIB4o6tMEyx7
	 LlympDT1tJ3eVI/NLpub3SSn4gd/MQ+ax8VnlQq4cW62NyfwKhSSE1izRx6MM/oPEeEeY
	 5TLsFFyOJxZVJD1oXx2hX5QIqW/GBiZf5ETMvB/ms9iM2bo0vh3jWKrbp3pasUrGxELky
	 b9czbTfWRovJchPz7Ds3+fOODK1oxcuiDxtqpVF5dbGwO4KZX7ebSYXrWfXwb6uwPVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387826;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EwAVHKVDFGsXXWtgaD874cbpEsfBlvmR5JnQZcDoskw=;
	b=APxMH15Wqv+ASjE0HZg7dtT0qCjpEEuy6mwNL4tV/XnVnw2zaK8UFI9IYWQOukTG7p+O
	 8genz9+8AZiIPta9yjcIPWYYjM+EN2ctG8R4ZrDCro1wx5GP58kiV33Dk6TNcYBqGucCo
	 2AEupyou5l4edWAPX0G2nn7BQJQzE4S9X4eSMf+vuJdAO8ipi0V0ALQAtOoL24/fV4AyJ
	 Y09QQYtffrw1yaTDA7Y+juS6VlDgehb4nekmJzIkkzjpeRr/vThCxkZi3SBE8VGlsWgrH
	 foLOqOo5ZfY6bNBeY9KKGjC8nuY4SzCZLkr82r1H/OrK0BcizbcwNDtlK/f2hMr1YXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r0KlghIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A631606A322;
	Fri,  4 Dec 2026 12:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r0KlghIt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9789E1F000CE;
	Fri,  4 Dec 2026 12:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387826;
	bh=EwAVHKVDFGsXXWtgaD874cbpEsfBlvmR5JnQZcDoskw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r0KlghIt/ENqK8/JVpRyVkvWHl0LWNf5IY6V5UWkbUFlIzEfbZwfKHgDie2A3JMBQ
	 6HhMGeh5gu0OgbicWrdqwz3UNWJ65AtucjEHbJQY5Hmua4VYfGLUrFgLsetvHojx0G
	 1avugZ/ywXGhYif/UqObE4/sQTGMaFsHYLw/cmQ4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kees Cook <kees@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0374/1059] seq_buf: Do not print an empty line from an overflowed seq_buf_do_printk()
Date: Fri,  4 Dec 2026 18:58:25 +0900
Message-ID: <20261204100653.973844472@linuxfoundation.org>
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

From: Kees Cook <kees@kernel.org>

[ Upstream commit a09fb764832dd7dbb9ccc38a9830f7294889c8ae ]

seq_buf_do_printk() prints a buffer line by line, then prints whatever
follows the last newline. When a string has overflowed at exactly a
newline, an empty line is printed since the pointer hasn't reached the
overflow mark of the seq_buf. Switch to just check if the string is
already empty and only print if not.

The only caller is the memory cgroup OOM report, so this could only ever
add a blank line to a report whose statistics already did not fit.

Add a test that registers a console to count the records that
seq_buf_do_printk() emits. It counts the records carrying the test's
marker, and the records holding nothing but a line feed that arrive
after one, so that unrelated kernel messages do not disturb it. Both
states that reach the flaw are covered: exactly full, and overflowed.

Tests passed under qemu on ARCH=x86_64 with GCC 16.2.0 and CONFIG_KASAN=y,
and on big-endian ARCH=s390 with GCC s390x-linux-gnu 16.2.0.

Fixes: 96928d9032a7c ("seq_buf: Add seq_buf_do_printk() helper")
Assisted-by: LLM
Link: https://patch.msgid.link/20261005155708.1471260-1-kees@kernel.org
Signed-off-by: Kees Cook <kees@kernel.org>
[ sashal: Dropped the seq_buf KUnit test hunk, since this tree has no seq_buf KUnit test file, and kept only the one-line seq_buf_do_printk() fix. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 lib/seq_buf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/seq_buf.c b/lib/seq_buf.c
index 23518f77ea9c5..1cd32ae73ad32 100644
--- a/lib/seq_buf.c
+++ b/lib/seq_buf.c
@@ -118,7 +118,7 @@ void seq_buf_do_printk(struct seq_buf *s, const char *lvl)
 	}
 
 	/* No trailing LF */
-	if (start < s->buffer + s->len)
+	if (*start)
 		printk("%s%s\n", lvl, start);
 }
 EXPORT_SYMBOL_GPL(seq_buf_do_printk);
-- 
2.53.0




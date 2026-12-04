Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388068;
	b=aPRh9aJ9HkYB4w/oXSGiz5DVFlc0+mhw/YoC//zh1BrmxkGJ4vI2bXkbNTuugsIORCG4
	 h1gMBj31ShO4LGksLsK03eonMiCsjGJYFxe/ouOJtQSgIYpfLgl0bGhrA6418RbC2aoMM
	 qkHxmKFXLveFCbkSjhdqPJ+hgpcLP3/KX9dJqtXKmJNm9/3D86EhRF6TujHYFTvon604T
	 RMApvQpY4UGC39vUlYLZjtXJ/Sn9A7KB15HE1jjunA4LIa4PyJkVRcsCg2Qm9Ks/tE+hq
	 BfE89UT7ayXNTDgziC11x0KMzQJds40xxoNhY6Nkxs0ih5Qtk/Z7+U4EO6MJBt/sSyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388068;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hRj2bVwL7aWY2N86kcKyhPZmXyM/ndzojh8dPATBfqc=;
	b=Fe+05e+NQy01I2uJZEJfm5PDYvuG8KoE+Lqm6xUFNdiIKzqlyB8Y4mwgk1wasp4KyEsg
	 EvaDmYun1Br0b8Jsl0oW3FHNj9HgIfQxcnWcCZ9rhgK4qIAfKZvOIU+CVkSDuxAXPXIF7
	 UNFPFD2v5ydakYEIm1nb2+et5+I3a05Hv/M7S9stnGtgmwo99ft5aGu5VCgZQDctFJqNt
	 aZ0/mMWwKP3/g4aywNDQk7hztyZlaTeX1sqtD+YJPsXpzjuTtoeOTm/XtnpQfm8/BLoQM
	 jUQObZ/cVFxYxhDX168F/7HvC4qrlUeBCP3TN818rwh4TqF51FvmMfBPjqoX4OfVUnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zDj2Eo6x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C84606A322;
	Fri,  4 Dec 2026 12:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zDj2Eo6x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 096171F000C2;
	Fri,  4 Dec 2026 12:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388068;
	bh=hRj2bVwL7aWY2N86kcKyhPZmXyM/ndzojh8dPATBfqc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zDj2Eo6xcHUciI5MsjZxCzTHEWGHo80ZXCya+6J8xv+lWP6VJKVuSsiBC4gvdXJtN
	 cj3hLDkUnz36PkmcpE8WdFC2z501GTZPKK8s4pRxFG45kEpL0yI93/H8es1x+3hJfs
	 ndO1c5+U0JfG44olF3uxuBmiUi5EStIGRJk2i/fg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: [PATCH 6.1 0472/1059] tracing/selftests: Fix false bashism in kprobe_non_uniq_symbol.tc
Date: Fri,  4 Dec 2026 19:00:03 +0900
Message-ID: <20261204100656.481535883@linuxfoundation.org>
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

From: Steven Rostedt <rostedt@goodmis.org>

commit 88d5f8cb8a6276194ac8c1de44f3ed77d7e938ce upstream.

The checkbashism is giving a false positive to the kprobe test of:

  ($"foo" should be eval_gettext "foo"):
  if [ "$(grep -c -E "[[:alnum:]]+ t ${SYMBOL}$" /proc/kallsyms)" -le '1' ]; then

This is because it sees the $" at the end of the grep as a bash symbol.
Instead, escape the '$' with a backslash as it is within quotes and that
'$' is for grep to process an end of line character and not a bash
variable.

Link: https://lore.kernel.org/r/20261029211218.3749963a@fedora
Cc: stable@vger.kernel.org
Fixes: d22c3e0088e85 ("selftests/ftrace: Fix unique symbol check in kprobe_non_uniq_symbol.tc")
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Shuah Khan <skhan@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 tools/testing/selftests/ftrace/test.d/kprobe/kprobe_non_uniq_symbol.tc |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_non_uniq_symbol.tc
+++ b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_non_uniq_symbol.tc
@@ -6,7 +6,7 @@
 SYMBOL='name_show'
 
 # We skip this test on kernel where SYMBOL is unique or does not exist.
-if [ "$(grep -c -E "[[:alnum:]]+ t ${SYMBOL}$" /proc/kallsyms)" -le '1' ]; then
+if [ "$(grep -c -E "[[:alnum:]]+ t ${SYMBOL}\$" /proc/kallsyms)" -le '1' ]; then
 	exit_unsupported
 fi
 



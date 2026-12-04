Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385282;
	b=X46dgvJC5xy/l1o8b/Y9WtuevXR9QTWSzTrhpA5GJCl0iIbjaZPVaW2SRGs+fHHXw+l7
	 R3sZ+tv9WghNo2ueMaJLe7AqZ0twM6b/Z0PyvYJQY4AstexzP7yC7zdmODFB4RQTf7VZ2
	 FXayPa+3Z4IupOz3tTH9+EkgtPOcS+H7cq+B/ElP22/hjZ1RESyiC5UDfUEQjq/+JAGG2
	 LCeRLJoQ9Pk1pa0DMfNNoes1wXnNhumk4c8bjZpEMVSblpusKLOguy6ExSGdDaDffQd+5
	 2+eIXQwYgmWyHbbzpuNE0Fpv+dhSyPJxWigyfPLseZnjqdNrQGBPIaKaJ2ulQBtD0cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NoasTZ2ov40r4EjM2c7975EfLniNA5r5vhCSYAXJSdE=;
	b=WiRExVVc2YcG6QBWnXAjAN1iGdcJ9JMJ5whFIwFYRGVeg12fTno8Aq0hNNvS7Kci1Igd
	 kuuWgGyiYYuEkknlh8XCeDF5M8s+GEmWkO+9byRVJPkib5bKQivqQ95XRjpwQFtuxZN5m
	 7y6K8Qq0C30gC6tyhbYkZb7ISiTBEsfVY80KGEXGsilWxgSFGlBr1E7ReQmeQ/7GzUGDX
	 RIS/ecwb6nc4NP7q8kDl2cJPciZpBGh8qsFiVVd5xDYRxQ3esfcQ3Rm+2XKLm8sZha9dg
	 gh/miwPlr+uqVYJpAQNrXuqW+Nhkuokmf+sX2sCxtP0UbV5F5R+KNJcT7TxVJb9/hDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0lMhgP6Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0780606A684;
	Fri,  4 Dec 2026 11:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0lMhgP6Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5F5F1F000CE;
	Fri,  4 Dec 2026 11:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385282;
	bh=NoasTZ2ov40r4EjM2c7975EfLniNA5r5vhCSYAXJSdE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0lMhgP6Qkq5+sGwdM96nZ9RkCAFOxbtCAaFK67T9puaEVfLSEZT1+mO2GHxVBWisb
	 6S0fskuftowgsrnB1c5dMW76WmZebcRoJLg9oeHttz8zCA4Ry+SnpgTwxcYL0wHjEA
	 GJh796YmmlZZWgyo3XuN714JLLpbJDyQ9tUZFqUI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Steven Rostedt <rostedt@goodmis.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: [PATCH 6.6 0490/1167] tracing/selftests: Fix false bashism in kprobe_non_uniq_symbol.tc
Date: Fri,  4 Dec 2026 18:58:37 +0900
Message-ID: <20261204100714.825861525@linuxfoundation.org>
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
 



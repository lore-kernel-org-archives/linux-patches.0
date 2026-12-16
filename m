Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440260;
	b=RFUtZ05CgDHo2XQuLe0LA5UOVMHyfPVEI255px13D+hlHypUGOXMbrMaE6Ld8gGCDWiV
	 xScnWFvA2HPrq91T0rRrJyV9yxeSc2hm222PvRdic80vCl24ISLynmwL5yBCdPgh1cVKw
	 n8glg5u/t606ru6Lf1yxIkjqjae6/mfkiakQ1p/DSluhWkwUCE7v5d+SJzFycPa5WDEEu
	 okDXHXuWF7B1lc3pW4rP2sLPK4CuCV/9PcoxsEaSF2jT9K2Sc0ghCvHH1XxJmeIySPRhM
	 fMeIHi1q4UqYoI25n6ihbfZWLWKBgRR+gM3DikgEiHjcffZFrK9EptTvXYPF6Ehuh1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440260;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/HPIEr+RmVbo3PxTymj28x1OnZ9H7UcypwAKGPn1EKE=;
	b=sQMNbuuCslS1iAjtI9VPV2U231gXrGWO2OTiRedH8GSD2EyfF5rMM9w58lVdZ6qbgS3Y
	 v8nG3Gw5e1DD5T6QQOMlYTW98Uck5kfqK05VfHrcQvw6wl3qYAEZiIzmIDQ/pSXOZi826
	 HZdA/HtT7OIuCQEzqitAkVngnJNtI8khVxh1BZYQfYCAep7lfxK9HuYjmIX002qYGvIVp
	 kZ+aeu3QTb1k2kOn9DRAeMVqahcZ53Mlc8mukHB41u1BBv3O47334TrPreTHmPSl4i95P
	 +qQh2qWl55QEYduK+sA6z7NUOefrXrqIW6pDO1s1eYGmthJnL8DE7voSXFBLdSbU26A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="s5/L8g8v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E41606A336;
	Wed, 16 Dec 2026 16:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s5/L8g8v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EF9C1F00936;
	Wed, 16 Dec 2026 16:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440260;
	bh=/HPIEr+RmVbo3PxTymj28x1OnZ9H7UcypwAKGPn1EKE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=s5/L8g8vsI6ZjvDMihbPbqiTL7BCOqCu4weknBRX+3Sfu6/jT5o8g7FwqCaOg0BNV
	 05esBJv4CngiR1nxLYGoSFZJAyxyqbZxUO1H9Lk0q8xjjXrADyg+Hhh01cJikls+X7
	 rsctisvfdIixSueGPKYapB/hoXQodC7V4BXnBnDo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	David Carlier <devnexen@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 964/986] fprobe: Terminate the fgraph_data list when the reservation is not filled
Date: Wed, 16 Dec 2026 15:53:43 +0100
Message-ID: <20261216145352.096408055@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: David Carlier <devnexen@gmail.com>

[ Upstream commit 1d653a183973f5283a3db5a38cd5e195eb152244 ]

fprobe_fgraph_entry() reserves shadow stack space for every fprobe with
an exit handler, but only fills it for those whose entry handler returns
0. fgraph_reserve_data() does not clear the area, so fprobe_return()
parses the unused tail as headers left over from an earlier call, and an
exit handler can run twice or despite its entry handler asking to skip
it.

Write a zero word after the last entry to terminate the walk. A zeroed
slot does not decode to a NULL fprobe on the arches that encode the
header into one unsigned long, since arch_decode_fprobe_header_fp() ORs
in FPROBE_HEADER_MSB_PATTERN, so make read_fprobe_header() return NULL
for a zeroed slot.

Link: https://lore.kernel.org/all/20260917212407.384468-1-devnexen@gmail.com/

Fixes: e0a384434ae1 ("tracing: fprobe: do not zero out unused fgraph_data")
Cc: stable@vger.kernel.org
Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: 9b053c350a4a ("fprobe: Use unique IDs to tell fprobes apart")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/fprobe.c |   15 +++++++++++++++
 1 file changed, 15 insertions(+)

--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -175,6 +175,11 @@ static inline bool write_fprobe_header(u
 static inline void read_fprobe_header(unsigned long *stack,
 					struct fprobe **fp, unsigned int *size_words)
 {
+	if (!*stack) {
+		*fp = NULL;
+		*size_words = 0;
+		return;
+	}
 	*fp = arch_decode_fprobe_header_fp(*stack);
 	*size_words = arch_decode_fprobe_header_size(*stack);
 }
@@ -207,6 +212,12 @@ static inline void read_fprobe_header(un
 {
 	struct __fprobe_header *fph = (struct __fprobe_header *)stack;
 
+	if (!*stack) {
+		*fp = NULL;
+		*size_words = 0;
+		return;
+	}
+
 	*fp = fph->fp;
 	*size_words = fph->size_words;
 }
@@ -510,6 +521,10 @@ static int fprobe_fgraph_entry(struct ft
 	if (used < reserved_words)
 		memset(fgraph_data + used, 0, reserved_words - used);
 
+	/* Terminate the list, fgraph_reserve_data() does not clear it. */
+	if (used && used < reserved_words)
+		fgraph_data[used] = 0;
+
 	/* If any exit_handler is set, data must be used. */
 	return used != 0;
 }



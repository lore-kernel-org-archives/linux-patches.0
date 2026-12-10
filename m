Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913458;
	b=VZGvCFhk33Id6aXIwm+OmyAJDDee6a6GSas6pt97gh3jcF1VOuFi2kMBaB3CbDUV8lck
	 NZhLhSRwX8CPEExONJFBIrmE3o86WXh849TkvIbQXq/bKQKgc8y6wC/eSUuulYYK0f7vl
	 eF3UR4SRfytZ+0IFZaTo8mbCLFT+N2Hw2HJ5Sy9YZyPF7fqEFiTYZsmONhtH5pRUe/J+G
	 kly6/xqKnho6SBpV8bNNCm4KIxoHGhJWyQPtO5CSD1DJVEKwk4WcM3d9li4/enWzQ0eYr
	 GiOGXVAgeEO78plBBKtGM+yYtv3kLgOtEwRRjcqi+oV3F+/Y1eYH2ysBZI1JqkHGL1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ajo2uz7NU0kMZtiCgXBIm15pczxRTJMI5mFCb/1hox0=;
	b=rzA90g6Zgh6QzYV2NhpZZ46thVTGZRQ3ahgcqyZLTVuZXXQvv5kVygcnexOPlah5/bpu
	 hNLQZeU4dVEw9IV83R4zC0I8RJtQy8YYaITv/SdoQQ67Vdb2n/JNU8btI5GV4RLzLvhCn
	 VhhzZW3TKFUpaTsU8lasR0xovyywtVLaso+hjddmESy6bg4xLNiL9+w06yEavKHUOqpRg
	 3hWtYbz48/RpF2ByK89koFjaiIiHI38I4xAuPFN/+A5s547vIn04X9HyQO7HhDwqHImzL
	 B1kTHkP39nm4FccDm1LjZBEbFaiLdpp/8M0+npqdfIKrcEuRGmMIFQ8KowMGHdbuRiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EOGwvDBT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A8D606A325;
	Thu, 10 Dec 2026 14:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EOGwvDBT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C08731F00936;
	Thu, 10 Dec 2026 14:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913458;
	bh=Ajo2uz7NU0kMZtiCgXBIm15pczxRTJMI5mFCb/1hox0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EOGwvDBTREKu8it0KHiJ8wTq9nx5l3jVzmgpW4xySyotyW3TE8NzCdVnV+9/Vcho4
	 tXpMU3Tt2m+odyADEwTBK49p9ti1JkJk/scHlTLXP4ZKQXij5JTuLqfmIatzIZrgJZ
	 Wy3PNd5QDg4yoFQukuipyNGOCtZwDx8zSy6sopPA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.18 477/588] tracing/filters: Fix glob matching on zero size string fields
Date: Thu, 10 Dec 2026 14:39:09 +0100
Message-ID: <20261210134044.054404212@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

commit 83d6d1287410333dccad24573cbfb1c99b260e44 upstream.

The "buf" field of the ftrace print event is a char[] of size zero,
and filter_pred_string() passes that size as the length. The regex
callbacks take a zero length as a NUL-terminated string of unknown
length, but since regex_match_glob() was switched to glob_match_len()
it treats it as an empty string, so a glob never matches:

  # echo 'snapshot if buf ~ "st*r*"' > events/ftrace/print/trigger
  # echo start > trace_marker

Use glob_match() when the length is zero.

Cc: stable@vger.kernel.org
Fixes: 0a6070839b1e ("tracing: Prevent out-of-bounds read in glob matching")
Link: https://patch.msgid.link/20261126215220.1205315-1-devnexen@gmail.com
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_events_filter.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1100,6 +1100,10 @@ static int regex_match_end_dynstr(char *
 
 static int regex_match_glob(char *str, struct regex *r, int len)
 {
+	/* Zero is reserved for a NUL-terminated string of unknown length. */
+	if (!len)
+		return glob_match(r->pattern, str);
+
 	return glob_match_len(r->pattern, str, len) ? 1 : 0;
 }
 



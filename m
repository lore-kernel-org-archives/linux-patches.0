Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916661;
	b=DT/BkwavG0LGzEatNJ+n5fQa0ThbTizeSBUj/ujjYvaJ2DDAEinxuVtDSZOplpPMbPwA
	 m/t6qZIxGm//HF+NTdUoH/I2jeWL66jHBklcxruC81Yd0QCa3KPJNYRZPSQkMBpnMpGfI
	 lTuxtiNMTVRNgd6wg6l+kCeWd9+H3tEh90JDSHfr2ZeT2CSoNnZvYNi9/sg+3eB3ndOYo
	 3q2EqOdPWqYC40kl6jr+46PY1DWvCozjl7I6gTpBVI06qvV9PNVum7WvGyIwYh7rlU+Hm
	 nwf5snwv0tw/id6xhuH1Mig7b0XU1Nnj0xR2YmcYA9vKl0t6u7l43iIUjqsfT+spASQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916661;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bFSXK+2FiUk8BH3WcwN7bV6738LTdxtgPW5UAmhLgVY=;
	b=lSH7CouzWystnkmoTEs3hQJdrRrK8u0F7c7ksna3rGakd+6dPzJwr2il4CBx/B7ea++r
	 htVnB5hipQggvqo/BYCjKnYfFrnS7gy1OmqGdfBwuXu+iZcsvUybjWQQvQuwAJAASkgxx
	 /RWIcXD/Ysq5n3j+4duQN44pfiX49hgu6Jm1OWtinE9JTAXl3Xa4cgYJDYUK+Feqz8CZH
	 4GqLs2azEKTZ4koy9bORBN5tZ8t0cPcXPWgLo+g/MIOvzE/n4IOrNbw6IGoqoPKx7rmT+
	 LhZA0t7JVOsTZajZgP7F1lUAOf+RHVHkx9l2zkKxsJu9w8xvdZ3iawfoMeKhVcijxoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QugbSEAQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E44B606A31A;
	Thu, 10 Dec 2026 15:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QugbSEAQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A78171F0092B;
	Thu, 10 Dec 2026 15:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916661;
	bh=bFSXK+2FiUk8BH3WcwN7bV6738LTdxtgPW5UAmhLgVY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QugbSEAQmwT/nf9nn5v07EuvIc+OD1dmoM96iL+RECZLYPkFwH4O1BBaX/vAeHq7Z
	 EUIkQbI5TgKb029b+949c/Ag3G+HqnfIzdfp5aH+/gQkHOlNTW6dD4lpumdBFSM/1Q
	 FTACkQgt4LKOdiajqE19FXeruxS/ikm/XZf+mib4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.6 454/502] tracing/filters: Fix glob matching on zero size string fields
Date: Thu, 10 Dec 2026 14:40:02 +0100
Message-ID: <20261210134035.143512829@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
 



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911250;
	b=PpHa8UT5K0UJ1b95Spz8z26MDdiVsZf0Jv0k5FFD6PcNFpvij4CsBOPt5mV2ixtebDLI
	 IcXkJWlEkZh9FOfag2RxUkeP6U1jAZF6Ekub/03IKOM/2hvIKbus1x5RPwujBesyF4lZS
	 5COW4d30WU11AoD3290EPP56klC02yB14QzOE432xwThEhKNygLQWtsNit7geEFJ0eMgS
	 dZAyHwTIz1DvqPAfUcXLADpq75Mb7ycg5ljzthz1WMac0hV/rMI6QN08Y+WZX5Dv3ayae
	 sn7rTNlrxA3rVyKBF5XAhM27y3RyQ2ZbeIMyFCIKLFyr64rfFSwY4ZhuRIoFg3sAzeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911250;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zsxUIvs0SFo2hk7ZEtkoprUrSt26Rii7SBaWMNu6TZA=;
	b=HJnacLwb34lKZujT+yjS+aNvCZZpzfUfCYyJHz5sAYZ1uXp5/vXWQ8aIzlvqIyCjskDV
	 8oZxlNaShV7HDU0xtWqhjukGrpqRQYvhoAJSM/24+Eqaz0l5RXXmFe4CCjIlBhZrwlsMj
	 T5MVfxpPSgcPTWQxCpW34gisFbmpDS06itH5FK7cLkD1I7OX1IZ3PKXSq0JxKfVa1T01T
	 eMmAuuUdfZuwDwcpql0XYg7OO7h4G+9ycGvQBEbHyRo6T/wrGlCl3psAfLNEEh6eA7F9L
	 Epzl8c9V0wOK61pM5W5cd1XmfzLEcmX4qZxf4RklXM72odI3JDjWlo2UsSffCvUGVUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lWYCZhZS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DE3606A32F;
	Thu, 10 Dec 2026 14:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lWYCZhZS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8071A1F00A12;
	Thu, 10 Dec 2026 14:00:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911250;
	bh=zsxUIvs0SFo2hk7ZEtkoprUrSt26Rii7SBaWMNu6TZA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lWYCZhZSyRaUcaipxjnvC/o6yjbotyGLOoLZYqnApxTXjL4/HzekzvXz0d1OVhcM5
	 3JULrtB0cVtvcCgyrLHhdtgcGlyio6VMwAOkRQZf1mu2OKBEVaA+gK5VF5PJF6N6B4
	 nJSOs7NgQJxDXpZZE4rTT8DyvfY1wpqu/Dz3lQGE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 398/509] tracing/filters: Fix glob matching on zero size string fields
Date: Thu, 10 Dec 2026 14:39:05 +0100
Message-ID: <20261210134033.917954679@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
 



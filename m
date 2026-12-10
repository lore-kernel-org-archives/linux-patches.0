Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915171;
	b=sPbVIib5pNP9HPysC4e6wh2RrdaXfKv9g3duDRdZp4YxsgWtF091BK+lbK9FH9rig+C8
	 rRx2dtgrZEisbBqs3BLlcOu0xiUEqEL4piDIaQJAFb4yrO2Ye8Y7U9XYTbPgVnCjyaRXs
	 SNZKvLWgEsSy8sHovFUOacs3qyisfTgUwmeTo0VrtpA0yqv7CCURLmNA5prYBSv2Nlc3t
	 ftt2+8DpSAjOSmP2FPkDlJ0hEHFh0Uzl2TmbBMh7ILR6ghbRSC2A/JAt/yrGB3v8b9QdQ
	 3mD3852NFBf/H9Ze/s5fsk0M/A6TXWfO+daiPg5qX0TIN47w1v2mGQ6/f1kdDhkyWhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915171;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2I770eRcncireKwqlFDCZshAfRmzgQEIIZVmM4fDLQA=;
	b=AOtdhl7A8UF/U8krBa2XsOmKWm6vXuGttW0Eaalf8M0+mHXr3/rhHB/d4QpdL751Muq0
	 uRP6TPoobaYPWM3Zjh5SlCUu+BBhQVuCLhg43XhXakbuz04yKAXkL5UPRpqieA/e52Pga
	 EKnBzF939+b3dsF91bYtyogjd69tPVoTGexzksVAnloOGBagE3SGtav2mcu9UcKThxl1m
	 NSZxERU+LBvWZvqiRlHaVILyUS5e/qZtCNGR+f1BBwdEaHpC9WP8b9CvZO2BDcm5jhieL
	 /saHdJcZfvw9YF7WwOvUjxdVhROpDOXXkFlXJwkk5bOEq3auV7/Se89iBvIbrq67RTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gwm8klNH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18CFA606A31A;
	Thu, 10 Dec 2026 15:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gwm8klNH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D7311F0092B;
	Thu, 10 Dec 2026 15:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915171;
	bh=2I770eRcncireKwqlFDCZshAfRmzgQEIIZVmM4fDLQA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gwm8klNHnjS7yNiV3gjNKLwoW+O+Tgn9LvUDzyzjbwfrPLs1VJ7N2pmQpD3CaKi8N
	 Ov0nNx3eE8OO1ERE8dd4GS+2eWb56qRV8UHVHNtioqLfXJV+CES0GVJl94/26Y282a
	 F3YVL10iafK/V2+t9IwfdVi+3PYDQJ5tI77+kRRw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.12 529/592] tracing/filters: Fix glob matching on zero size string fields
Date: Thu, 10 Dec 2026 14:40:00 +0100
Message-ID: <20261210134045.623127162@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
 



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911219;
	b=aUoDz0gHRYTCT9vCLwXHDA8kRpdDWpi42o1Z3sBYJxJEfmyDeWyO84QKpdT6IkPjJcqo
	 8y685o3XGFuQ8d8BHvLH8OBWDOj7HtQjzEsKFzSdOY1N7nB6ASRGUVWPk2T8EL/YGRGlZ
	 710+aBwQkzrSYvZvhS5QtF8E0rUQjlg40oZpuhR0oy7CTPsNoK7EBL/e7lB/Bk4EdkcGT
	 JtXlZd9EkcH5yagQl1pJRukPlcLREknrc6VTtSFr22oJZhNT0mT9W8T/90R5Rxer+sdQG
	 ngbhdXnFpEYqYCAxNseFc6yb2dyJHYaBbr4wb55QAKVLQ0qvUkBC2IPbmkLHVgeUxPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911219;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oXArs70/6zys3bqO3FgFPd0t2ygkA48ybOeN1mvjWDs=;
	b=xzTSX3SDWpEPW84IqZoJCBTOpgl+fs6LRMNiRY6Mv9BaugQ24VjPxRXG08iaE03KoU1s
	 xjHB3/uVJfmUlwLVmdMBhQNqR1wpPW9L5TX5LyB2Sl1F6TyWHh3X1lgQBad9xjxnH+Tv3
	 5/PpGz0QUcxRHjtmt85UNSfm25XhqQDABtsmfD8vGwpwKKhKYtfaFMAxtw9nqbvS1rASE
	 wj0KDG7TZr6Q3LVJGisfgA3CShzRLiXIB6fuEWIIsCi8nIHw9pxwP520uoNcJaq0SSLu5
	 LVxvOcw0y9pIPgsqz13LOBRP0gb8hfKYvUuUG4QVsYYkvXIqddoFULcBQaZxWAafEww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IEWa1zTo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF6C606A336;
	Thu, 10 Dec 2026 14:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IEWa1zTo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4E241F00936;
	Thu, 10 Dec 2026 14:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911219;
	bh=oXArs70/6zys3bqO3FgFPd0t2ygkA48ybOeN1mvjWDs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IEWa1zToVVlVwZzeNAWbkUbFjgN+U/KI8NmrVyr5R9QPWdqHH682U9k4+A3IGKELf
	 fNonfx34s7AE1oJyG2B930MjzMbzBucQCYZ0FhO07UPxYiJS9yt7URacnr/2gnIzkv
	 XI+sO9vwQwMcRsW/wA+b+OLnat6RemkNBE45NWnI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Vincent Donnefort <vdonnefort@google.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 388/509] tracing/remotes: Align field offset in remote_event_format_show()
Date: Thu, 10 Dec 2026 14:38:55 +0100
Message-ID: <20261210134033.645222237@linuxfoundation.org>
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

From: Vincent Donnefort <vdonnefort@google.com>

commit 234b2dc7e7ac867ccc8de7ddf29718b058965c83 upstream.

remote_event_format_show() doesn't take into account each field's
alignment leading to an incorrect reporting of the actual field offset.
Use the existing field->align.

Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261009132848.709379-1-vdonnefort@google.com
Fixes: 072529158e60 ("tracing: Add events to trace remotes")
Reported-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_remote.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/trace/trace_remote.c b/kernel/trace/trace_remote.c
index 2d5bc423efca..7e35f48ae467 100644
--- a/kernel/trace/trace_remote.c
+++ b/kernel/trace/trace_remote.c
@@ -1098,6 +1098,7 @@ static int remote_event_format_show(struct seq_file *s, void *unused)
 
 	field = &evt->fields[0];
 	while (field->name) {
+		offset = ALIGN(offset, field->align);
 		seq_printf(s, "\tfield:%s %s;\toffset:%zu;\tsize:%u;\tsigned:%d;\n",
 			   field->type, field->name, offset, field->size,
 			   field->is_signed);
-- 
2.56.1




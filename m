Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914057;
	b=ykkeIlDrLuKYHSzRmSzsfzDWxQXUDJisJ7Yb1jDHQ8Z/j1RJoVB5b1TavWMIEKBSZ5rz
	 zIiZz/QDBxMBJnOvYyajxJyHsKLXc7JDk8/oFRCWYZfSQ2baQ2VVZMK/Uruu5Ph0uUU3Z
	 HDI45NmzLxxZOQU3z6heKLUgiFCGXIj3jaT0GIZEM/GSs8q5w8AM0IRizgTw4XvUtdmYo
	 p1/vfSEPbBu+vfVNk6lHJfVZhi9THF95T2UP8FQjJpa/Pl4+Ulx38bJgS5PwdEiDbTjMG
	 If6FMQp9We7zr5zut1uvNMKJYdr3dRHdBc+NxjvmFI9rGUZPbCvR6PODs8FHysad+ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z/5kA/DS/4XkRs+86S3HdeW/PxQ35NlDvgFVmHXmzck=;
	b=a8ymu7EcXc12EKb3gDFjrWMJod9MiB2uriR3lAzvHxdImNWcHZ3eifYMvmoZ+bhaIxOA
	 H07PzmN9jfMYi8whUiA7Sk6Z2bRcLCznCYvqQ9GV02JOd3Owmz+w8Mw8uvHfaekunTtcG
	 YK592QZ94+vzvndBpZrOG2KEevPI2UCGCpODDAVlXJ3OV9DJbq8KnYW/rItCLaf/J2nnC
	 4e1BS55yRdp9bmUrobJmk9losBxdvdXVWX0KBtkuYpFqgEXeoWUISExRzq1hl2pdee0yX
	 1kain8e2dE+TR9q4W56TPDA1AoQBAK7PUX2+5sppA34RHUawa1AmvMcP1AtnyzVuPzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cGJxLCyd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244F3606A329;
	Thu, 10 Dec 2026 14:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cGJxLCyd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7793D1F00A13;
	Thu, 10 Dec 2026 14:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914057;
	bh=z/5kA/DS/4XkRs+86S3HdeW/PxQ35NlDvgFVmHXmzck=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cGJxLCydlpqbjnQvCl3CJLkGKpj77sgfTVV/ItjOyaiN67CKiK94c32f5qOmgNoF2
	 akKJtPViWRxhXexfDjJkeY4LVIa2y1ZVcRtlyIR8dNFeq+GMLWOwr7ertiinaFJyQT
	 EioR5z6fsnvcyPoXDsdL/bK6tXzC444ApuAQY0Lo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eddy Tsalolikhin <eddsterxyz@gmail.com>,
	Kyle Zeng <kylebot@openai.com>,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.12 131/592] tls: set the copy cursor before cloning plaintext
Date: Thu, 10 Dec 2026 14:33:22 +0100
Message-ID: <20261210134035.765869130@linuxfoundation.org>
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

From: Juan Agustin Niccolini <juanagusnicco@gmail.com>

commit 80a141905909ae1f46938180e7fb8c7291363c9a upstream.

tls_sw_sendmsg_locked() copies into the open record by cloning space
with tls_clone_plaintext_msg() and filling it with
sk_msg_memcopy_from_iter(), which starts at sg.curr and sg.copybreak
as left by whatever last added to the record. The copy trusts other
paths to leave that cursor in the right state, and they have not.

Since commit d829e9c4112b ("tls: convert to generic sk_msg interface"),
the path that adds the caller's own pages (sendpage, later splice) did
not move sg.curr, so the next copy wrote into those pages. Commit
c5a595000e26 ("net: tls, update curr on splice as well") fixed that by
making the splice path leave sg.curr at sg.end with copybreak 0. That
is only correct if the clone adds a new element. sk_msg_clone() instead
grows the last element when the cloned range is contiguous with it, so
sg.end does not move, and the copy starts at an unused slot, wraps
around the ring and writes from sg.start, into the spliced pages again.

The spliced pages can be page cache pages of a file the caller opened
read-only, so an unprivileged user can change the cached contents of a
file it cannot write.

The copy path always appends after the data already in the record, so
set the cursor there before cloning: on the last element with copybreak
at its length, or at sg.start when the record is empty, as
sk_msg_reset_curr() does. That holds whether the clone grows the last
element or adds a new one, and it covers every path that adds to the
record, whatever state it left the cursor in.

This is where the cursor should have been set all along. With it set
here, the copy never depended on the splice path moving sg.curr, so
neither the original bug nor the one introduced by its fix would
have existed.

I found this bug during an LLM-based audit. Kyle Zeng and Eddy
Tsalolikhin independently reported it before and are credited below.

Fixes: d829e9c4112b ("tls: convert to generic sk_msg interface")
Fixes: c5a595000e26 ("net: tls, update curr on splice as well")
Reported-by: Eddy Tsalolikhin <eddsterxyz@gmail.com>
Reported-by: Kyle Zeng <kylebot@openai.com>
Closes: https://lore.kernel.org/all/20261030042138.73739-1-kylebot@openai.com/
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Link: https://patch.msgid.link/20261123063842.64536-1-juanagusnicco@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/tls/tls_sw.c |   11 +++++++++++
 1 file changed, 11 insertions(+)

--- a/net/tls/tls_sw.c
+++ b/net/tls/tls_sw.c
@@ -349,6 +349,17 @@ static int tls_clone_plaintext_msg(struc
 	 */
 	skip = prot->prepend_size + msg_pl->sg.size;
 
+	if (msg_pl->sg.size) {
+		u32 i = msg_pl->sg.end;
+
+		sk_msg_iter_var_prev(i);
+		msg_pl->sg.curr = i;
+		msg_pl->sg.copybreak = msg_pl->sg.data[i].length;
+	} else {
+		msg_pl->sg.curr = msg_pl->sg.start;
+		msg_pl->sg.copybreak = 0;
+	}
+
 	return sk_msg_clone(sk, msg_pl, msg_en, skip, len);
 }
 



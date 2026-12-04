Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384128;
	b=qEQ0+XMKg2purLqawunY4fKtrMZoCLpUYc2oTSaWQOgB+C4Zif+AGLDH0OKtLe0YCv8e
	 LFqsgngFgmPPZ8InYSmkuT3grYG3LdmIJK/CQxgpFmVX07Mhkr2US/8HL0/OGV+7ibTFI
	 tC2qFa+G0CYIKh+aiDATnBovVQshlf1hJ/DCr9V/QM9hUl3qbAsiGIQGQ65rflU9PUqsb
	 j95sAe9xVD0jWbdInZ49es1OvKjnb+YbL13375/ZL1ZV7sBVBR6GHYEzZmay60UvwXc79
	 LynqeOuXUVRQiUeQTgzDjDLgmvvhMEvGy7xCgjuY6LfsejAwnWVtEuBkrEs+lQgqXig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384128;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w9EHN3vmY4avPLQmTS/l9C+0gqa2blIEhnwoMbkM07Y=;
	b=lVkJ/KrgJQ3eSIKiqmNcy8VxGZON1wa34d9PP7L6YjuUWqfmNieKiP9WUfy+Cnr0PJro
	 C0F8FP1WhLj33XAk2/zOzLe0KmxviLDffkqaW9gWulgf8vfw7EsU3oovLn3Ei9nDvpgGH
	 rLUNuNcMZWbkYD5p1GurINET/3BvzdzPR4DCGRF0Qq6hcz9pb5jMthhk+M8cpLi32AoRR
	 wbPIsIRocIy6qouXckCqckE3g2IdLnnpv93B/Lb74I/roPUqGs8j5Zfn3KsbU4lSI+HRO
	 qm/bMeKxAVT1n6S+KUJMUAYCZP6gpde2LBVuBnSlhB2s4PxcQQR5NLvCTPBK8FL0jsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Hk6pnHzM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202CC606A322;
	Fri,  4 Dec 2026 11:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Hk6pnHzM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A3391F00935;
	Fri,  4 Dec 2026 11:35:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384128;
	bh=w9EHN3vmY4avPLQmTS/l9C+0gqa2blIEhnwoMbkM07Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hk6pnHzMVSelWPJHoYCQcICKh3NLEQ+sb9zycCruYiIS7XhQpZVNApOikseaGYJr/
	 KxssjqPdrSuWIJjAQAfQKsOey6Vc9aVt60WjL6yCx+wAenWGIfE7fnkzYHez5LjvHU
	 o41FuQcAJCv1dUrvl7KS9L8rn1bk0BSYgw6foRCU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Beau Belgrave <beaub@linux.microsoft.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.12 501/555] tracing: Do not allow user events to add a system name
Date: Fri,  4 Dec 2026 19:09:04 +0900
Message-ID: <20261204100628.030813504@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Steven Rostedt <rostedt@goodmis.org>

commit 761a77e09577bc7e5fdaff1d11bbff3486a87bf9 upstream.

User events currently do not support the addition of a system name, but
the parsing does not check to see if one is specified.

A kprobe can add its own system name with the following command:

 ~# echo 'p:mysystem/kprobe_event schedule a=%ax' >> dynamic_events
 ~# ls events/mysystem
 enable  filter  kprobe_event

But if one tries to do the same with user events:

 ~# echo 'u:user_events/test u32 a' >> dynamic_events
 ~# ls events/user_events
 ls: reading directory 'events/user_events/': Invalid argument
 enable  filter

It corrupts the file system as the event added had a '/' in the name.

Until user events support specifying system names, just return -EINVAL to
prevent the corrupted file system from happening:

 ~# echo 'u:user_events/test u32 a' >> dynamic_events
 -bash: echo: write error: Invalid argument

Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261118122520.4a689710@gandalf.local.home
Acked-by: Beau Belgrave <beaub@linux.microsoft.com>
Fixes: 7f5a08c79df35 ("user_events: Add minimal support for trace_event into ftrace")
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_events_user.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/kernel/trace/trace_events_user.c
+++ b/kernel/trace/trace_events_user.c
@@ -1040,6 +1040,9 @@ static int user_event_parse_cmd(struct u
 	if (flags)
 		*flags++ = '\0';
 
+	if (strstr(name, "/") != NULL)
+		return -EINVAL;
+
 	return user_event_parse(group, name, args, flags, newuser, reg_flags);
 }
 



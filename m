Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382762;
	b=IJCezk1rmPiT9UYllpkkmR+eLFu4/wA17gzyH3RI1/9d0c725C4a33wLvjH4BgjZUg8N
	 xTJkksgLX3wYRAM3UKx/Jc1nqeWeyZVPN4gGPQf06tNW80A0G13RXoJNTPUhyaZjp1wNX
	 ys3IvJFdI2QBLLd7eI9C6gKGv/XrGZ0qcXxfyCrxMiGCTON+12PEvVoqE4LXIYxVTf+YK
	 mKHSdTV0JinqxwKsxz2g40mr3wIEh1iiCpF1vMQZmrGhu7KQy2scC2YUmo+yVnzKPab4+
	 rcLPNUP0enYfrjElhQsFiUy4vpxBTsa/oEz9Kur4FYgE/hCj49Bpot5TBmFd4DrOvHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382762;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iTQaMQQx8pdATfKoPW/nVjEb4HX+2AtZeWjTTAry5iQ=;
	b=GCKyPBakVg0EmXIosQCzlPbH/HjAxrwevWqzFB3d6G5MIaty/mUcAowVSfbU0yYisbfA
	 DBAUuloCGryvgdlLQ26mCNy1Ni3kM/EA7sqwbgX+Vo+xUp2NSAJPQcleL+L0ug/uWLyi5
	 XDCRsLi/sK0xShgSMYXZ1wROwmcgK1O/8JtJOyVTGbrsyIAFXD2TaAcRn0SDh2lVu9rak
	 zNEiSatkgNJJEba3yz94prsDFKtSGzQkQ28AmloCo0KNoekePTSoqkMgLvEqQyrMT/EH0
	 M5KoKZgVQjmC83P9fYzBrWwB/MuttLefS6pv6s0Hbjur7e7VGV5qilkBC8IKne6kU7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Nu64y3Sa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99029606A337;
	Fri,  4 Dec 2026 11:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Nu64y3Sa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3525C1F00931;
	Fri,  4 Dec 2026 11:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382761;
	bh=iTQaMQQx8pdATfKoPW/nVjEb4HX+2AtZeWjTTAry5iQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nu64y3SaFpFsMTERBjogBAnPEfhg1SHsgO4oCj3HVLjsGXdcu88BaTbVXHjoWvmbY
	 SeKv5I979H9WanE5RNJMOpAGNLF9ImYJerPZY6NThHUD227lpZW3VyzLvj6Vvh17ce
	 eH+MYDjKd6GkhAECdtlcMzL9aOs5/waVBSP/yaPo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Beau Belgrave <beaub@linux.microsoft.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.18 592/703] tracing: Do not allow user events to add a system name
Date: Fri,  4 Dec 2026 19:08:11 +0900
Message-ID: <20261204100643.501029200@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
 



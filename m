Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911244;
	b=N4wkZKPR9htgKR+jA+FdjudnwPk7nfdR3gCqUO2y7owc3ggD85R+l1I0tVpbbygxphGD
	 a2DJ5KzLLdo5d42yD2m26crhSS/CQ05l7V/IBXVhi9ehXdvHH2lyD/1V9f2MFdt6GwL2n
	 ZRQdfqJroEcOUMTiik3FwUHoj+VkU4nPtQoYRqdVXdVN/BvOsr64VzlEmEG8lrYajEQu2
	 ZUSyKnGms1haxiUyDIcbdDT5XZo9iII+JcoWguJ3yfIS9Nh++jKONLlX74C3yICudl6Ki
	 UR6Tlru9nGshUTyRZUWuulzK3asweDsZQdM0sriDbJTWrS+G/1x/x74IJBHnv+JTu+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911244;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jwq4fQM2iF921QITNMJdLVrw1+qS2pNQcJ9cGnKMLoQ=;
	b=398lY3d+sJi2JNCOKzMQBL15D1ICEt1HCyaqbBHpJAHPx7V1piPI3W5UYcU4B9I9cUip
	 /juU6JS4mdFe8bdeo7JWsoGHCrAPM+r18Li55FhweLbkvmfpWFbY2hgq0x9O+33eUt/XD
	 yI477JjwP2mDpsUVeA1hjLGXlkPYh27C+eVboBDW0fBKYB5oxg4bCP1NvZ/5KgGb2ytZ+
	 K+tqtAVB5bjalWMeKsmZ86TioVyPJYJFJ1XUov5uJztK5h0MMiiUbpX+snLcXCMbMlyyl
	 CLFxAAYqHneDMyssTGARJbsKXb6EQnbAgRVl3mQKgpVjdaL0rf0FtDt4PagjqiTzZVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=126t4Axr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C150606A331;
	Thu, 10 Dec 2026 14:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=126t4Axr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE4C61F00936;
	Thu, 10 Dec 2026 14:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911244;
	bh=Jwq4fQM2iF921QITNMJdLVrw1+qS2pNQcJ9cGnKMLoQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=126t4AxrO4y/NJhSqz1RNEUMCIH4qzLnvJQAng6J4DwFdwagi802vZr9UQoSFtE4e
	 G2+Yh6jWtsPWo3ILUea5xV6C1r+wgAT+8CwYq7O3HxP9xcsL/SU9Bx4kDIjx/rPy1k
	 CtbXVHcSPCGMsvAgOS4hIeQwFEoVzOFGfKkinZlQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 396/509] tracing: Fix trace_event_file leak on read-only instances
Date: Thu, 10 Dec 2026 14:39:03 +0100
Message-ID: <20261210134033.860399708@linuxfoundation.org>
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

commit e78d3e4a9d72dbd17395118ae896b2a4d2da546d upstream.

event_create_dir() takes a reference on the trace_event_file that is
dropped by the release callback of the "enable" eventfs entry. A
read-only (backup) instance only registers the first
NR_RO_EVENT_ENTRIES entries, so release_ei() never reaches that
callback and every trace_event_file of the instance is leaked when it
is removed.

Move the release callback to the "format" entry, which all instances
have.

Cc: stable@vger.kernel.org # 7.1+
Fixes: 2c79da099aac ("tracing: Make the backup instance non-reusable")
Link: https://patch.msgid.link/20261201215912.723997-1-devnexen@gmail.com
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_events.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -3239,7 +3239,7 @@ static int event_callback(const char *na
 	return 0;
 }
 
-/* The file is incremented on creation and freeing the enable file decrements it */
+/* The file is incremented on creation and freeing the format file decrements it */
 static void event_release(const char *name, void *data)
 {
 	struct trace_event_file *file = data;
@@ -3261,6 +3261,7 @@ event_create_dir(struct eventfs_inode *p
 		{
 			.name		= "format",
 			.callback	= event_callback,
+			.release	= event_release,
 		},
 #ifdef CONFIG_PERF_EVENTS
 		{
@@ -3280,7 +3281,6 @@ event_create_dir(struct eventfs_inode *p
 		{
 			.name		= "enable",
 			.callback	= event_callback,
-			.release	= event_release,
 		},
 		{
 			.name		= "filter",
@@ -3343,7 +3343,7 @@ event_create_dir(struct eventfs_inode *p
 
 	file->ei = ei;
 
-	/* Gets decremented on freeing of the "enable" file */
+	/* Gets decremented on freeing of the "format" file */
 	event_file_get(file);
 
 	return 0;



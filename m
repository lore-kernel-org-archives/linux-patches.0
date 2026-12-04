Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388091;
	b=w1Jq/otwpb6Y9AfvS/+VJVNP+PCbwA+s5bIpompOw5+bJHLAu/hmA23o5eb7l2Tk8UK4
	 ywep4uyJEZXFTKo0zGJ9IR3QQtXE5qW99OxDHEpWZTaR3SRc7j5eqh/AgSkcKxLo7fTsV
	 G6KYFwJGjqscB2QOCHJx3OiBws9kJj5a/XHzTxZQ+tVsn8dgb+9KQopiX/EKl7Cl0AFiL
	 4bMDmMROPdqsqTuQmT6pwQhMkw9f2imoJhaVI8xGuwCWfhui6JeuCI2TJtoxu9936A88k
	 KimYEq2zXEtROq1KeLwi5i1eDJL0+mexCv1sx2NHbIWfWnkrfvZKVi3z25yWFmOpfmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388091;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I4sE+lf4KgaA61vg5tQtcqNMG6VBiBZ+idPVysZZVM0=;
	b=1Rqn4fRmY0xWeEN0u1gJ+UVG39kLY6rSsUqf3Rp1OBChy/N9DFttuAe1J5Wydza5HeGd
	 eHh886G7Scc9zoks8c0XzLPQ/WY7uJMuGNwKGYPo74YRCmLDmWRgu5Ei2eCu6H7qLlBkz
	 i/z4JL/GeONz95u6NvXQIqhsPEbL8pmwhhBqhlxf0sHgD2LegySi7AWQbArDo9OXuBxG4
	 ErPBUXgNCoNKJCWiBgWWQkx+WFpTchGHsARz+8t2aIMVbmBbIy/hBO7R6nLCYbGane4fa
	 zgflKdF6opKNvVC0Hh4wiQIz44vQKYLiRTsn05QqmCgvSdJBBC8pCK2+lsk1X4VazKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KOmevRS7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CC4606A322;
	Fri,  4 Dec 2026 12:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KOmevRS7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E80CC1F000C2;
	Fri,  4 Dec 2026 12:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388091;
	bh=I4sE+lf4KgaA61vg5tQtcqNMG6VBiBZ+idPVysZZVM0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KOmevRS7uD848lxb/au84R9WJlXXPolZyDbKrBAGXDkkwY3+JEB8PUsYbXR/KehdN
	 wNsCOb1NOKvj6jrH1qXnMYliQyvyK9O5TT3V3q4iLPDeYEbOLcx/UabI+foHEOWhW/
	 X5tiIDVMrBnyvlcu7uicmP9ReiUilPVZUAvUvuco=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.1 0479/1059] aio: dont let exit_aio() return before complete() is done
Date: Fri,  4 Dec 2026 19:00:10 +0900
Message-ID: <20261204100656.654089448@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Christian Brauner <brauner@kernel.org>

commit ac4b449b39e605123c12ea10042cafc9b6f39603 upstream.

exit_aio() kills all contexts in one go and waits for them with a
single on-stack struct ctx_rq_wait. The count starts at table->nr, each
killed context drops one count in free_ioctx_reqs() and exit_aio()
subtracts the empty slots afterwards. Whoever drops the last count
either calls complete() or, if it is exit_aio(), skips the wait.

With a full table skipped is zero and atomic_sub_and_test(0, ...) only
tells us whether the count already hit zero. free_ioctx_reqs() runs from
the percpu_ref RCU callback, so if exit_aio() is off the CPU long enough
the last callback can have done its atomic_dec_and_test() but not yet
called complete():

    free_ioctx_reqs()                    exit_aio()
    atomic_dec_and_test() // 1 -> 0
                                         atomic_sub_and_test(0) // true
                                         kfree(table)
                                         return
    complete(&wait.comp)

complete() then locks and writes a completion on a stack frame that is
gone. So hold an extra count for exit_aio() itself. Then the last count
is always dropped by exit_aio() after it waited, or by a callback while
exit_aio() waits for it. An unprivileged user gets there with four
io_setup() calls and an exit without io_destroy().

Reported-by: Kyle Zeng <kylebot@openai.com>
Fixes: dc48e56d7616 ("aio: fix serial draining in exit_aio()")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261030-work-aio-exit_aio-v1-1-83942022a4c4@kernel.org
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/aio.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/fs/aio.c
+++ b/fs/aio.c
@@ -919,7 +919,7 @@ void exit_aio(struct mm_struct *mm)
 	if (!table)
 		return;
 
-	atomic_set(&wait.count, table->nr);
+	atomic_set(&wait.count, table->nr + 1);
 	init_completion(&wait.comp);
 
 	skipped = 0;
@@ -943,7 +943,7 @@ void exit_aio(struct mm_struct *mm)
 		kill_ioctx(mm, ctx, &wait);
 	}
 
-	if (!atomic_sub_and_test(skipped, &wait.count)) {
+	if (!atomic_sub_and_test(skipped + 1, &wait.count)) {
 		/* Wait until all IO for the context are done. */
 		wait_for_completion(&wait.comp);
 	}



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385419;
	b=z031WV9567LSAM+SztJ2ZLeH+jGkXqMzMoq3s1LFIjhkDKghnR6xaM4CjegQM78v/T2R
	 Gis9LRT/CQAcRZNmb0ppSfTqM6cTjqB+SvL+0O7JLVUkMOn4l1XkcFZqEw6mSZkABJpr0
	 mRYjszHVX+uFDybmKgR9PpbU/jOBbHSmsWQwiPXeVEaE7oGBnNVgD+cgFMyzAUQx7gfKD
	 H8WJNtJC2Zi4KCBro3/5wcAK+8chKSM3xuaIydqMp4+MC3ONv4uCIsygRaX5dcfUY8/re
	 1YywdwPGpbdUxZE3JnGD1dp8GuObBXGaATlj8O/QctNBwfF6FGcAzOoMpilPYlfyU6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385419;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fRT/zyq6/6wgOfDT1oCzx7LKgvUnNZG0AcajeFRTwu0=;
	b=rje2HfWdC1dNbzmmPilKNEdjaA0qM1zQUpSA30GZV5XVDxKCOTWvMgTBeoJIYfNNMvu6
	 +JnN26MN6lL/pHH0Zy9T2pIUtTzrDWEw6VH1XyhNR1akFaXkWfbgFPWHE41cfKCHXl7sr
	 wskmvNhqtQeZWIIox0ezTvQV3ts+81sgdjth414ZUc88Pqm8I0HLopq3N8UUGZyR0+Gbn
	 TJ9WV5eHQpZhIaihW973CHARhel4h7XwFu7bynJJYPRShpHjaXxCF+IUhyYXC0mZfKtKl
	 CsV4n88v3kB5sm0dWkxv1ly6vtvBcu+xzM62WhjDH9UWzxEpiOPrgmA7z4i5H/nHVAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qyEFmnrf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C1D606A322;
	Fri,  4 Dec 2026 11:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qyEFmnrf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05D571F00897;
	Fri,  4 Dec 2026 11:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385418;
	bh=fRT/zyq6/6wgOfDT1oCzx7LKgvUnNZG0AcajeFRTwu0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qyEFmnrfpw4E0Ota4xbb5x+bP/SpNgeqY6FD12GPhZxfcJkzph4GYhwP8GjyDgtWQ
	 1yEZTIzBb7BVascy6pAHu6BRKGLAVlvzzY4wuzldYZ0INpF6wFAVIR87+t4np/2pUe
	 pLMB3B41iwnmMcvKawEgR+xgRP1L/RNOSD7vEJ4Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.6 0498/1167] aio: dont let exit_aio() return before complete() is done
Date: Fri,  4 Dec 2026 18:58:45 +0900
Message-ID: <20261204100715.037820084@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
@@ -917,7 +917,7 @@ void exit_aio(struct mm_struct *mm)
 	if (!table)
 		return;
 
-	atomic_set(&wait.count, table->nr);
+	atomic_set(&wait.count, table->nr + 1);
 	init_completion(&wait.comp);
 
 	skipped = 0;
@@ -941,7 +941,7 @@ void exit_aio(struct mm_struct *mm)
 		kill_ioctx(mm, ctx, &wait);
 	}
 
-	if (!atomic_sub_and_test(skipped, &wait.count)) {
+	if (!atomic_sub_and_test(skipped + 1, &wait.count)) {
 		/* Wait until all IO for the context are done. */
 		wait_for_completion(&wait.comp);
 	}



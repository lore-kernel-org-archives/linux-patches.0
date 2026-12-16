Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435789;
	b=1UzDvz5pSDRMeGHPBHGZzxjvI+4Qe70KbDFpSovVnUN1Zmligk52/e35Mh7NtcDkMkjK
	 UqyEvnXSF2k67cWRL97nVq3Zm8GExCm9E2A+hnPJ1V8LU3QpNLCVHPxsIjHb4kqL6mPh5
	 vZGOuQL1azicpXxscOXdxxGev/d/sTQo+7DBPwhtmznYDIvbGbxLekWNw+8tdZY0pCzbR
	 iSVp6uGSW5Xmz9QdvjPfjt/Zx+gM0teRSjgTltOwDZS7ukabWWr53wRur08ZweGbek3Gy
	 aOCDqbIvQWKrqYtK7mcPhojoC8xSWgQR+njdDh2sp38P+PHr2dahiYDItCSDQ76uUyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435789;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ju79U/Ag3xuHz/oYs1eEqmtm5p51CyXsOfBLcld0wfk=;
	b=FbOzhg8gzlsUAU4LKEQIYPxsMjA/cAjHy2kvVuua/yZZvbMAtAwLEs3+QDo/dfL/937/
	 aEH8O6vDI4zud9xOs0/DLGKv0qycOyPN6xd2+5g8U95MISHkW1yjKAQMsr2UZ6bW9+KOw
	 10tb2WAwWkq4M+vmA/wVL0NsyK9AxGd+dIWDrSSrD0C7WIv+BPCAPF7q0Y0sjUIa7c6vD
	 rqGx4tHMRRkiluRbV2lAKgML5vca0My57Genjo4pj+AUPCSVaMeYzETxMqcbGAdXcEr+8
	 oVGDFyQ1L/kF5gFBBAcEecqzovt6vXF+GeLT/qhu9krAwcY2AYaRkKYQT1c3v8iAlhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MJH+zfI+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA600606A320;
	Wed, 16 Dec 2026 15:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MJH+zfI+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0473F1F00936;
	Wed, 16 Dec 2026 15:43:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435789;
	bh=Ju79U/Ag3xuHz/oYs1eEqmtm5p51CyXsOfBLcld0wfk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MJH+zfI+FJtpx8yzf9RRNaDkXoiNrvhbqgO9U5mY1MX3LzZlkPNmLggCJLNp/nESH
	 gEKmbxTof0GGD30iTqKnaDmUF+W9aPbFAYrMPdb+y5LYBcJ+MgMipbnSronrXFXtma
	 TpQ5X56Zs1npkmgZLJyJv0EZjtuKGln9zb/vhjWo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 0777/1124] ring-buffer: Use irqsave for the reader lock in ring_buffer_poll_remote
Date: Wed, 16 Dec 2026 15:48:38 +0100
Message-ID: <20261216145402.272679650@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

commit c7c0324147bb023221c1e78bbf038f7e1e46d43e upstream.

Calling rb_wakeups with the reader lock held but interrupts enabled can
lead to a deadlock: the irq_work might run on the same CPU, but will
block when acquiring that very same reader spinlock.

First, rb_wakeups does not even need to be called under the reader lock.
Move the function outside of the reader lock scope.

Second, the reader lock must be acquired with IRQs disabled anyway. Use
the irqsave variant of the spinlock.

Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261130152335.2304881-2-vdonnefort@google.com
Fixes: 2e67fabd8b77 ("ring-buffer: Introduce ring-buffer remotes")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260602171146.2238998-1-vdonnefort%40google.com # patch 8
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/ring_buffer.c |   13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -6923,14 +6923,19 @@ int ring_buffer_poll_remote(struct trace
 	struct ring_buffer_per_cpu *cpu_buffer;
 
 	if (cpu != RING_BUFFER_ALL_CPUS) {
+		bool wakeup;
+
 		if (!cpumask_test_cpu(cpu, buffer->cpumask))
 			return -EINVAL;
 
 		cpu_buffer = buffer->buffers[cpu];
 
-		guard(raw_spinlock)(&cpu_buffer->reader_lock);
-		rb_read_remote_meta_page(cpu_buffer);
-		if (rb_num_of_entries(cpu_buffer))
+		scoped_guard(raw_spinlock_irqsave, &cpu_buffer->reader_lock) {
+			rb_read_remote_meta_page(cpu_buffer);
+			wakeup = rb_num_of_entries(cpu_buffer);
+		}
+
+		if (wakeup)
 			rb_wakeups(buffer, cpu_buffer);
 
 		return 0;
@@ -6945,7 +6950,7 @@ int ring_buffer_poll_remote(struct trace
 	for_each_buffer_cpu(buffer, cpu) {
 		cpu_buffer = buffer->buffers[cpu];
 
-		guard(raw_spinlock)(&cpu_buffer->reader_lock);
+		guard(raw_spinlock_irqsave)(&cpu_buffer->reader_lock);
 		rb_read_remote_meta_page(cpu_buffer);
 	}
 



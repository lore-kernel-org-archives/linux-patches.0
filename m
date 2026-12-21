Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868851;
	b=byJSopUYOWkyuySm3CBR+F5lk5W+JRYUbXLSOx0B/sYRxS88roDifqCz0OHHgZIW5lcx
	 /HPTKAyr0ZNmoBe34IaIDzdDrUm6496fwvXpqFiN18sZCmxsLiZhiZTwDQcstEIJ+oAPo
	 wMbVvumcmzbc8B6uwE9P4J1H4ZKDnTg7rjA0bwoms7vgzJS7pUfq4S3ilpwbgG3ota0Ax
	 K8ja9YlIgIQ38GpB2g2y3QhRm4hf9V6WN9NFzRnyFzVmLftq56ZgsB/Q1qJJiDxi3TdLH
	 lUEnRCIJ6DWdynNVq+8lpFyeaER0+v4UfQD8HhV2FUaEr8lLkyeaqvKJB0X6S3W+6qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868851;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kMeQOSxTPALa7/gdDAraq6bVk+WkvbW2L1GqoIe/T2I=;
	b=m7d7BYuO210r8eFdg29bEjgLYgZe196bYb8wY+TptVL6k7RoG7lS3WiYKyzDFIuZZ3lN
	 WoXjB69BJ8DtcdEOhsexpcEzB4l4cECO1B1/HKzWUUYq/EGoKLlQaD8zlVeZOQVGDSqeM
	 H+Nxryu5jwcVLry0LD18JnMLulU+FhJ9wbYSFWTZdzHrYNw6Jkyuy0hzItUpt1Qv5/gwV
	 VtgUTV9qfeEYfOaA8C8nrn1QV2Xsj86gVviFIQ37lJDVpCIV6jaopaAfQTkEfCrIfi+qY
	 o6Up+bBUudWrnyT4a+UNdhEt+u6Ys+PEBs6KFXVNP8Hpid6OFcu742dwGfpGJsEQ96w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UzaLOZmv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7925C606A31A;
	Mon, 21 Dec 2026 16:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UzaLOZmv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC1AC1F000D9;
	Mon, 21 Dec 2026 16:00:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868851;
	bh=kMeQOSxTPALa7/gdDAraq6bVk+WkvbW2L1GqoIe/T2I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UzaLOZmvZzA6gNBComXh2FPmKw56FTYolWdlBmAAPREinrdcx4Bx+ql5DkrZWLdeM
	 3uZpLIb5aZax4iSuXOiYBU/g0554lAe5zy8PE1hPV2ijjlo9elcjIE6Lt+ZOfXw6fF
	 1YrUzmij8WxGCiBP7ZipP7cbniW7NWdcxMO1uxpI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tao Cui <cuitao@kylinos.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 7.3 161/359] LoongArch: Fix return address offset in function graph tracing
Date: Mon, 21 Dec 2026 16:51:01 +0100
Message-ID: <20261221155109.816244943@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Tao Cui <cuitao@kylinos.cn>

commit 664d65efc9f52410000ca62ee2394da5f8f8abe2 upstream.

Enabling the function graph tracer on LoongArch breaks tracing: the
recorded call tree does not match what the traced function actually
calls, and set_graph_function() can't scope the trace to the requested
function. With set_graph_function() set to vfs_write(), the tracer
records a bogus vfs_write() frame whose children are the unrelated IRQ
handlers:

  0)               |  vfs_write() {
  0)               |    irq_enter_rcu() {
  0) ! 130.380 us  |      irqtime_account_irq();
  0)               |    handle_cpu_irq() {
  0)               |          hrtimer_interrupt() { ...

Worse, for shallow frames the tracer writes 8 bytes below the thread
stack, and LoongArch has no VMAP_STACK, so neighbouring kernel memory
allocations get corrupted.

Now the offset of the saved return address is computed by
ftrace_get_parent_ra_addr(), which scans the function prologue for the
"st.d ra, sp, imm" instruction. And is_ra_save_ins() only accepts a non-
negative imm, so the slot is sp + imm, but the offset is evaluated as
-((1 << 12) - imm), i.e. imm - 4096: the tracer reads the parent address
from, and stores its return hook 4096 bytes below, the real slot.

Compute the offset directly from the encoded immediate. The graph tracer
then records the scoped subtree:

  1)               |  vfs_write() {
  1)               |    rw_verify_area() {
  1) ! 125.050 us  |      security_file_permission();
  1)               |    }

This path is reached only through the function graph tracer since plain
function tracing passes the parent address in registers.

Cc: stable@vger.kernel.org
Fixes: dbe3ba3018ec1fc5 ("LoongArch/ftrace: Add basic support")
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/loongarch/kernel/ftrace.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/loongarch/kernel/ftrace.c
+++ b/arch/loongarch/kernel/ftrace.c
@@ -36,7 +36,7 @@ static int ftrace_get_parent_ra_addr(uns
 		limit--;
 
 		if (is_ra_save_ins(insn))
-			*ra_off = -((1 << 12) - insn->reg2i12_format.immediate);
+			*ra_off = insn->reg2i12_format.immediate;
 
 	} while (!is_stack_alloc_ins(insn) && limit);
 



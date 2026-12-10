Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916655;
	b=3qzdhOCS1hTp0wRrZSd8V4qcu8utrum6aGBS+gRHsdqdZnPByLuKC5xEqh4R/AJ2Mhlj
	 BjjDqERSdR2/IBo5Zx4q4LAtVTWE5/xzifcoX3813BQQg8UEExDhhhTRHUXBZ2Oaw5nAK
	 djE2+dfl/3HMDFedZeBNsslgxp1HGXQBjcwXek5CoF/s68hlO3xQHiOKISrPUdfLet2/I
	 c2NGh/1oyUoNRjGEQIIPcDu0EjSkbUY4QCVEW5Vlro3Xq6kMSXUWkkO6Ax3qiZnaOBPMZ
	 F6tM6xONrluI/D13PNkJm9YWn9v1dxAuHdKxKwGy54QajRbFB9B4O37uH2Z9Xud5S6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oWD9n120baJfMcAozFdAey5s+s8/qPMl3XUf3dvXa0I=;
	b=zyDx1nsxRbycc6zr1V8fnVs7tlZWDUFriLACifGtTdVs5X4aRI6sVx3RwcGckQFwBVOK
	 5V1RXTUIa8+6DLuO8p5/fTLCkJFTwJZw38xEQuhm++qfUscy8cByzSwN1YydsyySVNbkY
	 2R/83eiUJpjzIM/lAAi5l97Mbg1HuWff/rMZvFQT4ngrjKne35mIH07xuJ0kcGJ+PeaAH
	 T6K1w8o1gnHSDR8peR80OBFGIyq+itgPUxxy91HfNTyhUpkjU66eUm4WorJkJ6t+/zHqL
	 Ve1IuuNx+G4v9+vWlS056kzbIB8sk6Yq6F+kiEQvdVm77AYXa3+BIrBq2LwzYFG+1XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uembyBay;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F56606A31D;
	Thu, 10 Dec 2026 15:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uembyBay
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 241CF1F00936;
	Thu, 10 Dec 2026 15:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916655;
	bh=oWD9n120baJfMcAozFdAey5s+s8/qPMl3XUf3dvXa0I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uembyBay4XVBoWyQi9bdehPnG9UfbKS6VIhDtxh0+7vHtqwG8Rs3mWqbUtjK8A9Nd
	 N4pwLJD5TP+4SjuXzsOD15CRw/ji94//V/5Oolm+V1hM1zxfo/ED5dOLUlyeedOBH6
	 4OU57iIgl2PmJwcxepRCdZTLJMXNB7O3kgA4W/9s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	sashiko-bot@kernel.org,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.6 452/502] tracing: Fix crash on lseek of recursed_functions file in WRONLY mode
Date: Thu, 10 Dec 2026 14:40:00 +0100
Message-ID: <20261210134035.095235105@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Steven Rostedt <rostedt@goodmis.org>

commit 498a0cd25dc6beb2df2872dc72c082ff6b4813a8 upstream.

The lseek method for the "recursed_functions" file only handles
seq_lseek() which is for when the file is opened for reading. If the file
is opened for WRONLY, it will cause a NULL pointer dereferenced:

Oops: general protection fault, probably for non-canonical address 0xdffffc0000000012: 0000 [#1] SMP KASAN PTI
 KASAN: null-ptr-deref in range [0x0000000000000090-0x0000000000000097]
 CPU: 5 UID: 0 PID: 1100 Comm: lseek Not tainted 7.4.0-rc4-test-00006-g4dca8a8ee893 #36 PREEMPT(lazy)
 Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.17.0-debian-1.17.0-1 04/01/2014
 RIP: 0010:__mutex_lock+0x162/0x2550
 Code: 08 84 d2 0f 85 a1 1c 00 00 44 8b 0d 38 cb df 03 45 85 c9 75 29 48 b8 00 00 00 00 00 fc ff df 48 8d 7b 58 48 89 fa 48 c1 ea 03 <80> 3c 02 00 0f 85 a6 1c 00 00 48 3b 5b 58 0f 85 3f 0e 00 00 bf 01
 RSP: 0018:ffff8881211afd10 EFLAGS: 00010206
 RAX: dffffc0000000000 RBX: 0000000000000038 RCX: 8000000000000000
 RDX: 0000000000000012 RSI: ffffffff8588bdfb RDI: 0000000000000090
 RBP: ffff8881211afe70 R08: 0000000000000001 R09: 0000000000000000
 R10: ffff8881083f8000 R11: ffffed10247ebc54 R12: 0000000000000000
 R13: 0000000000000000 R14: dffffc0000000000 R15: 1ffff11024235fac
 FS:  00007fb27d236780(0000) GS:ffff8882b4581000(0000) knlGS:0000000000000000
 CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
 CR2: 000055fb6eb6e008 CR3: 000000011d26e006 CR4: 0000000000172ef0
 Call Trace:
  <TASK>
  ? seq_lseek+0x60/0x3d0
  ? kmem_cache_free+0x14b/0x610
  ? __pfx___mutex_lock+0x10/0x10
  ? do_sys_openat2+0xd8/0x180
  ? seq_lseek+0x60/0x3d0
  seq_lseek+0x60/0x3d0
  ? __pfx___x64_sys_openat+0x10/0x10
  ksys_lseek+0x3c/0xb0
  do_syscall_64+0xcd/0x6f0
  entry_SYSCALL_64_after_hwframe+0x76/0x7e
 RIP: 0033:0x7fb27d33fa17
 Code: 8b 05 fd 03 0e 00 64 c7 00 0d 00 00 00 eb b2 e8 ef 98 01 00 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 b8 08 00 00 00 0f 05 <48> 3d 00 f0 ff ff 77 01 c3 48 8b 15 c9 03 0e 00 f7 d8 64 89 02 48
 RSP: 002b:00007ffd486d0258 EFLAGS: 00000202 ORIG_RAX: 0000000000000008
 RAX: ffffffffffffffda RBX: 0000000000000000 RCX: 00007fb27d33fa17
 RDX: 0000000000000002 RSI: 0000000000000000 RDI: 0000000000000003
 RBP: 00007ffd486d0280 R08: 0000000000000000 R09: 0000000000000000
 R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000002
 R13: 00007fb27d482000 R14: 00007ffd486d03b0 R15: 000055fb6eb6cdd8
  </TASK>
 Modules linked in:
 ---[ end trace 0000000000000000 ]---

A helper function "tracing_lseek()" already exists for this use case. Have
the file_operations for the recursed_functions file use that.

Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261125162834.2df4c684@gandalf.local.home
Fixes: 773c16705058e ("ftrace: Add recording of functions that caused recursion")
Reported-by: sashiko-bot@kernel.org
Closes: https://sashiko.dev/?list=org.kernel.vger.linux-trace-kernel#/patchset/20260502174741.39636-1-yashsuthar983%40gmail.com
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_recursion_record.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/kernel/trace/trace_recursion_record.c
+++ b/kernel/trace/trace_recursion_record.c
@@ -219,7 +219,7 @@ static const struct file_operations recu
 	.open           = recursed_function_open,
 	.write		= recursed_function_write,
 	.read           = seq_read,
-	.llseek         = seq_lseek,
+	.llseek         = tracing_lseek,
 	.release        = recursed_function_release,
 };
 



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386702;
	b=n5eGSQsN+9gUKPQeGM9pksJlixtJCMVd8Fh+dbwYrGjXRSjr8X8HgaOJGfeiStzBty8S
	 85iaG8nmQlfEdjb1nMXV420rFw6D70ZpqU3OBTzPh4UWJ7EmR1AHX39UXCVWJ2IcQlKTU
	 NNx1ijZyQlCGKJmQmDXXenrBavgpAqfItR1thQSr7PkTHV6RXzhMJ0LT0gYDFCXKz+XSY
	 X7jBugf2f4ZnXxuPuhU6wk2ohjkwZFeTZmCkw4iTYfdJrwXvettXQy3eKJB5tLI2/Voqn
	 oIvKZbOrDPGgJtM0JviVSo7250wcCr5vYxC0jsafKy64SIGSd4Innjx6L0kX199qUow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386702;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aN2AJX8iCeao234iUc9ZneW2YMjMJpvd+3rlwZfknO8=;
	b=v6tPCmmlAuPneRT1yGT6k6UTrpipK3zydqyM5GyC1s8JJ3ei3aIkewkHvYeMrQhYvSC6
	 3zO+MfQmFlSnXe9K+v3/Sb39g7KzpBLmQHiHWKzkMJEOfBk0IZuv/h978M5KeI4g9pr8G
	 Ow1P+YoOCbAyHVU64oMuDFVcATTdybzi13GaR2oyL3PANLV0sMxlVcnBX5sp/BA1ce+ZA
	 m6E7tE8uUPvIai5f6WSjL8FscpQRM549LrzuKRtw/dfn3xD/+KBju/OCDVHXI1wWbNBrC
	 SQnWxoD6Mcd0npo9nqdnX/5Azed5fDxxwfYo791BUcqwbOVtmqwA/h0Y66fwB5Bcu6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OVWnQu9p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BA3606A322;
	Fri,  4 Dec 2026 12:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OVWnQu9p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3105F1F000C2;
	Fri,  4 Dec 2026 12:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386702;
	bh=aN2AJX8iCeao234iUc9ZneW2YMjMJpvd+3rlwZfknO8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OVWnQu9paWa3cPtXjrckUYcxh/gPQw9K9mYgWXd5rLUqAQBEXRkO+JxwbJNIsxy5W
	 AwV6un5QILbVW1Ivp6pBUfe0mXCr1Hd2bnsYCz8w6kFHZ2VmUcKaoeEMZ3sepZ0m7i
	 gKZzsI/LwrOISnNoZNGpTiPRkENA+9ilbnfdksSE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nathan Chancellor <nathan@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH 6.6 1078/1167] powerpc/xmon: Avoid unsequenced accesses to tsk in show_task()
Date: Fri,  4 Dec 2026 19:08:25 +0900
Message-ID: <20261204100730.273699604@linuxfoundation.org>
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

From: Nathan Chancellor <nathan@kernel.org>

commit 9ea01307e6c824eb0b8934d95d52bbacae17887d upstream.

After a recent improvement in clang to warn on unsequenced accesses to
volatile variables [1], an instance appears in show_task(), which can
break the build with CONFIG_PPC_WERROR=y / CONFIG_WERROR=y / W=e:

  arch/powerpc/xmon/xmon.c:3262:3: error: unsequenced accesses to volatile qualified 'tsk' [-Werror,-Wunsequenced]
   3261 |         printf("%16px %16lx %16px %6d %6d %c %2d %s\n", tsk,
        |                                                         ~~~
   3262 |                 tsk->thread.ksp, tsk->thread.regs,
        |                 ^

Per C11 5.1.2.3.2, accessing a volatile object is a side effect. Per C11
6.5.2, unsequenced side effects on the same scalar object are undefined
behavior. Per C11 6.5.2.2.10/12, the evaluation of arguments in a
function call is indeterminately sequenced, meaning any side effects in
the arguments are unsequenced.

tsk was made volatile in commit a2305e3de819 ("powerpc: mark local
variables around longjmp as volatile") to ensure its value in
show_tasks() was properly restored after returning from a potential
longjmp(). Aside from that, the value is not being modified through
other means, so rename the volatile parameter and add a local variable
named tsk to hold its value throughout show_task(), clearing up the
warning.

Cc: stable@vger.kernel.org
Fixes: a2305e3de819 ("powerpc: mark local variables around longjmp as volatile")
Closes: https://github.com/ClangBuiltLinux/linux/issues/2199
Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74750637fc82dfcc423 [1]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Signed-off-by: Madhavan Srinivasan <maddy@linux.ibm.com>
Link: https://patch.msgid.link/20261115-xmon-wunsequenced-v1-1-42ae3fe45bf4@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/powerpc/xmon/xmon.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/arch/powerpc/xmon/xmon.c
+++ b/arch/powerpc/xmon/xmon.c
@@ -3259,8 +3259,9 @@ memzcan(void)
 		printf("%.8lx\n", a - mskip);
 }
 
-static void show_task(struct task_struct *volatile tsk)
+static void show_task(struct task_struct *volatile vol_tsk)
 {
+	struct task_struct *tsk = vol_tsk;
 	unsigned int p_state = READ_ONCE(tsk->__state);
 	char state;
 



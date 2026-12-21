Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870135;
	b=fzvzhS1csUbxWVpOT33BtS9uOciuoXxTYhjtBWC1fTzEco2VMCoGTJW1/zDHkfQXU/Cm
	 Y1kZLNIbOuyCuq0ii7P1nlmBOWrdT5b+8b27Ym+R7VlKDCJDtJiZe0WJ/JpRZyzpfjf5b
	 Bk4qysSY0prt8Am8mjLxiaiihBpSJS3TcM35/PnVgfLr1QxSAacQfYbkLasS/xRwgvcNy
	 LlbqhJCc+XbQoGxZZjxfY7gMuU0pNebN8lrGp/4lGfB34xajiwpKsItYgNqEhGqLZykZC
	 LtQ6fUtUgKZ6MNmMN/cNNCyvVmssH0f00mntHkSnkz96wjyvI8Hog/uC2uoGTeak1hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870135;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BKmGAJxgC/2fOjFBkjcHd87NvM3HMtbi6/INEUjAEcE=;
	b=qf+4LHC1PkBN4X+8s2XIZ7n+d2zeYKHGVzgxHzpi02tUTCeTBxyLIbC0bKW6ecyw2Y52
	 43ssGL74FkY/Odj0bkypxbfY/uuwFbUnLcE01vpB9cC9W5hfUII9Jvjko7iemf0eBg2/Z
	 mAE9z55Kd1a5nEtPl8fCEkzCMlybvOik0X8otuGSV0ZqySX4nqnFxIWwU7J2Ea8HIr1tn
	 4VXmMfSZmlq8YClLkKjd3KbyKkqaffF9VV746AlkxE5wJncB5/XNKbwJdq7MeymcMgB1u
	 qwCrtvF/zPLAvd0MQzhvDukRG+Tn2N3GcQtBBCPZ17ZQwT908VMV44FKj7BZ4dvdbAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v8OU85nv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39668606A31A;
	Mon, 21 Dec 2026 16:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v8OU85nv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99D691F000D9;
	Mon, 21 Dec 2026 16:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870135;
	bh=BKmGAJxgC/2fOjFBkjcHd87NvM3HMtbi6/INEUjAEcE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v8OU85nvrALab2OlSOkF1CAvmLpq0IEgPWJ36M7CyPUFHbgHZOK6Y+zLOdh5XyhdG
	 1jL1/U/ql2tqCooxvSVFdU4XpgP70keB8X+heC8LvDsIyO4pZj1+I/xf1N7OXUdZ8t
	 0P0/IKc0Zrkse4SgnJIVhqeHmE/pte6713ocjBMI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kernel test robot <lkp@intel.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 313/336] lkdtm/bugs: Remove volatile from element_count
Date: Mon, 21 Dec 2026 16:54:14 +0100
Message-ID: <20261221155110.659121737@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Nathan Chancellor <nathan@kernel.org>

[ Upstream commit 848eef0b4eda2ebe6dc44edcfdd225f97a016226 ]

After a recent improvement in clang to warn on unsequenced accesses to
volatile variables [1], an instance appears in lkdtm_FAM_BOUNDS(), which
can break the build with CONFIG_WERROR=y / W=e:

  drivers/misc/lkdtm/bugs.c:493:31: error: unsequenced accesses to volatile qualified 'element_count' [-Werror,-Wunsequenced]
    493 |         inst->array[element_count] = element_count;
        |                     ~~~~~~~~~~~~~    ^

Per C11 5.1.2.3.2, accessing a volatile object is a side effect. Per C11
6.5.2, unsequenced side effects on the same scalar object are undefined
behavior. Per C11 6.5.16.3, the value computations of the left and
right operands of the assignment operator are unsequenced.

This variable is marked volatile to hide its value from the compiler at
compile time. The same thing can be accomplished with
OPTIMIZER_HIDE_VAR. Drop volatile from element_count to clear up the
warning. The tests still pass and there are no warnings at compile time.

Cc: stable@vger.kernel.org
Fixes: 5d207e83ca41 ("lkdtm: Add FAM_BOUNDS test for __counted_by")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202611140405.wMowxoPE-lkp@intel.com/
Closes: https://github.com/ClangBuiltLinux/linux/issues/2194
Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74750637fc82dfcc423 [1]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Link: https://patch.msgid.link/20261114-lkdtm-bugs-wunsequenced-v1-1-b24f15ce1328@kernel.org
Signed-off-by: Kees Cook <kees@kernel.org>
[ sashal: Adapted the change to fam_count in lkdtm_FAM_BOUNDS() since element_count and lkdtm_PTR_BOUNDS() are absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/misc/lkdtm/bugs.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/misc/lkdtm/bugs.c
+++ b/drivers/misc/lkdtm/bugs.c
@@ -420,12 +420,14 @@ struct lkdtm_annotated {
 	int array[] __counted_by(count);
 };
 
-static volatile int fam_count = 4;
+static int fam_count = 4;
 
 static void lkdtm_FAM_BOUNDS(void)
 {
 	struct lkdtm_annotated *inst;
 
+	OPTIMIZER_HIDE_VAR(fam_count);
+
 	inst = kzalloc(struct_size(inst, array, fam_count + 1), GFP_KERNEL);
 	if (!inst) {
 		pr_err("FAIL: could not allocate test struct!\n");



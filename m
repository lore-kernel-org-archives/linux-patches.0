Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868606;
	b=oLLwcc0QddoqwjBS22NEsZ8wxznHRFKOOqMvmfhsuKVnaxUevznm1F+VMVXIPI7Xsdw5
	 Drf1dsYpCxaQlVz5uzDdUgQRQL5H0LCfTvbAxRA8F6rX8r//NfN5nOJtbxG3QPwEh/IiD
	 aZvaFEFkZi2H1MbVDC4liwO1VtPrsqcDxhV3oXRb5/C74WeC2KgkPFENbeno9wnIGoaGV
	 JD71ANg+HaeTqFY4yHk1yK5OOwccdH2EBz0aLDlPjpS5aR4NZ/BGFbMzMxSBDN5l6tAL6
	 OKfr0o/YQQsLT12Puybj0VqKCoD9C2t++MKvc5p9SB/AAV/6bEanYbqk3cDBToFMLtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868606;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JcfKxTmyTcskZo0MR1v+Wpvus4KKKXJpjwIALkWYqSA=;
	b=39gQuK1XuXyNDTPhjfvWMDlRFw9SgQjvaDaOnaGG2V+TrF6xaWA6C7jnS6z12sdwsDTA
	 nViuUd60ZJc8hA10VSirbvOuAyseaGCLzmDOqWQZlTmevNMlgHgd/CQUG/jZTXUULw9r0
	 rJl4QoWeIHiXFZq2wH3eBWqtTIAMmmuz86GNXqhYmt7s5l8JPSYa4/OFdTO5rU4v/ikio
	 fLx77l6jI8aKmkBX6QabaRZtFO4N8CTNoQSP4bn93EUcPnT0rOzSre1eF4tcJ8og8wKWp
	 +haTB7aIzT5pIvussGJjdwSRkhHHBsaL9Fa5ZcdbL7EfukToZrVUliXEp24Nsszu4MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zwATeV+j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A225606A31A;
	Mon, 21 Dec 2026 15:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zwATeV+j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 065421F000D9;
	Mon, 21 Dec 2026 15:56:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868606;
	bh=JcfKxTmyTcskZo0MR1v+Wpvus4KKKXJpjwIALkWYqSA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zwATeV+jgOLIpB0UaITnfI86oJjRDZXXrRcvkrR35ZLtgcveg94NlBCQzh7gfoNke
	 mrg6nbO3vXu3v1PgMVRZJHqa/qxQLv0fxcNIJjjmmUXsTjeNk1c8JX7+YfJrTsKw/v
	 BAisQBeYjSP6/0K6OI0vvS8l9OMVrJmP8/fY7buU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kernel test robot <lkp@intel.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Kees Cook <kees@kernel.org>
Subject: [PATCH 7.3 063/359] lkdtm/bugs: Remove volatile from element_count
Date: Mon, 21 Dec 2026 16:49:23 +0100
Message-ID: <20261221155107.475800270@linuxfoundation.org>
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

From: Nathan Chancellor <nathan@kernel.org>

commit 848eef0b4eda2ebe6dc44edcfdd225f97a016226 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/misc/lkdtm/bugs.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/drivers/misc/lkdtm/bugs.c
+++ b/drivers/misc/lkdtm/bugs.c
@@ -472,12 +472,14 @@ struct lkdtm_cb_fam {
 	int array[] __counted_by(count);
 };
 
-static volatile int element_count = 4;
+static int element_count = 4;
 
 static void lkdtm_FAM_BOUNDS(void)
 {
 	struct lkdtm_cb_fam *inst;
 
+	OPTIMIZER_HIDE_VAR(element_count);
+
 	inst = kzalloc_flex(*inst, array, element_count + 1);
 	if (!inst) {
 		pr_err("FAIL: could not allocate test struct!\n");
@@ -534,6 +536,8 @@ static void lkdtm_PTR_BOUNDS(void)
 {
 	struct lkdtm_cb_ptr *inst;
 
+	OPTIMIZER_HIDE_VAR(element_count);
+
 	inst = kzalloc_obj(*inst);
 	if (!inst) {
 		pr_err("FAIL: could not allocate struct lkdtm_cb_ptr!\n");



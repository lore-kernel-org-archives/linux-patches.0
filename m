Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386883;
	b=df9k6KEPCCGBtmAD3/M1B5fncGu8rVpBLLhYWbPKhFMsYjLqtSr5FL7c1fsE3dz18wyG
	 Ii7kw+Mcjxh4FempzaUCJZM7/SBIbnvlRguDqtL8LMwKnztLKziq135rRrCMthyHA9C3M
	 O07TWwoVBeEcP4nT7z0bO/fB6uChUuJdk3jNTkbDtAQPlzfdnCONCR8y320WfqVwJhN1+
	 ey8DFJINvQfLMEoabgwIVfxC8bHktuYc2Bp+kyTm3fKHeRGv0ujanxS6ZDkETM9qeo1ht
	 lpIuQaE7JutOZ/dvdHLKPu/Z+zK1HsKHxO112VygCLJC3k+PFXzwreuON8M4ss9oEJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386883;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b+QwZUoisyiztVNPjnvBrsJF7zfgmqiOMbXqtI1rzfY=;
	b=HcvmHJE73G/De/nWkmlBE7MHzh7eoAbzEswm2+ClyBGA163X7a+OZ4/EQLvbTeSbTb7L
	 wbnEcaq4iIoh3jOvjPGXRgGSmME9YNofzJc22YINxTbqBHYPmObfMC1Dfm0KssueJTHqQ
	 ODliqtacR6aiHwh+1IuPXY8wIIr+SubQNN7Ii+gvWzIM6xCYnQqpZu8WNJFTexNKztCap
	 fPGreso+kNCEH5mVnBZI8YFyJ8y8iZ1738SCopwFHnmzYO2vnGkoHazYqjVfiXzf/UW/4
	 GaLT73uUmxfo5PMxXitkxA2/scIg9WC4YRxUF1RjzDbVdfXyslBqKOHkXO4x+tqaWag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="mTxznv/i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1D2606A322;
	Fri,  4 Dec 2026 12:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mTxznv/i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5E961F000CE;
	Fri,  4 Dec 2026 12:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386883;
	bh=b+QwZUoisyiztVNPjnvBrsJF7zfgmqiOMbXqtI1rzfY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mTxznv/i+TLm2JzQvi4oYAht25yxBVWlFDbsPn+T8AIkE3mq4bdMwKoNDeM82yVBz
	 gHDs+yfICHMmR6SjUojoQF8JMMh8hihmChylG59ipm2LpvcCkYSKryZTxEK/xSLydl
	 z07AwO/oLouweN0fLQ0OUTS7FdkV+GCKlvEg+FHU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guicai Ma <maguicai@kylinos.cn>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.6 1152/1167] KEYS: Fix userspace buffer overflow in keyctl_pkey_e_d_s()
Date: Fri,  4 Dec 2026 19:09:39 +0900
Message-ID: <20261204100732.193682567@linuxfoundation.org>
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

From: Guicai Ma <maguicai@kylinos.cn>

commit 484dc27f031229b374446cf038fa9c7a84d0f725 upstream.

Commit cb481e59ea6c ("KEYS: fix overflow in keyctl_pkey_params_get_2()")
changed keyctl_pkey_params_get_2() to set params->out_len to the maximum
output size of the operation instead of uparams.out_len, so that the
kernel buffer allocated in keyctl_pkey_e_d_s() is large enough.

Because uparams.out_len is no longer kept, keyctl_pkey_e_d_s() copies
ret bytes to _out without checking whether the result fits in the
caller's buffer. If a smaller out_len was passed, copy_to_user() writes
past the end of _out instead of failing with -EOVERFLOW.

uparams.out_len cannot simply be required to be at least the maximum
output size in keyctl_pkey_params_get_2(), since KEYCTL_PKEY_DECRYPT
with enc=pkcs1 can return a plaintext shorter than max_dec_size into a
matching smaller buffer.

Pass uparams.out_len back to keyctl_pkey_e_d_s() and return -EOVERFLOW
before copy_to_user() if ret exceeds it.

Cc: stable@vger.kernel.org # v7.2+
Fixes: cb481e59ea6c ("KEYS: fix overflow in keyctl_pkey_params_get_2()")
Signed-off-by: Guicai Ma <maguicai@kylinos.cn>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/keys/keyctl_pkey.c |   15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

--- a/security/keys/keyctl_pkey.c
+++ b/security/keys/keyctl_pkey.c
@@ -113,7 +113,8 @@ static int keyctl_pkey_params_get(key_se
 static int keyctl_pkey_params_get_2(const struct keyctl_pkey_params __user *_params,
 				    const char __user *_info,
 				    int op,
-				    struct kernel_pkey_params *params)
+				    struct kernel_pkey_params *params,
+				    u32 *user_out_len)
 {
 	struct keyctl_pkey_params uparams;
 	struct kernel_pkey_query info;
@@ -183,6 +184,8 @@ static int keyctl_pkey_params_get_2(cons
 	}
 
 	params->in_len  = uparams.in_len;
+	if (user_out_len)
+		*user_out_len = uparams.out_len;
 
 	switch (op) {
 	case KEYCTL_PKEY_VERIFY:
@@ -264,10 +267,12 @@ long keyctl_pkey_e_d_s(int op,
 		       void __user *_out)
 {
 	struct kernel_pkey_params params;
+	u32 user_out_len;
 	void *in, *out;
 	long ret;
 
-	ret = keyctl_pkey_params_get_2(_params, _info, op, &params);
+	ret = keyctl_pkey_params_get_2(_params, _info, op, &params,
+				       &user_out_len);
 	if (ret < 0)
 		goto error_params;
 
@@ -310,6 +315,10 @@ out_up_key_sem:
 	if (ret < 0)
 		goto error_out;
 
+	if (ret > user_out_len) {
+		ret = -EOVERFLOW;
+		goto error_out;
+	}
 	if (copy_to_user(_out, out, ret) != 0)
 		ret = -EFAULT;
 
@@ -349,7 +358,7 @@ long keyctl_pkey_verify(const struct key
 	long ret;
 
 	ret = keyctl_pkey_params_get_2(_params, _info, KEYCTL_PKEY_VERIFY,
-				       &params);
+				       &params, NULL);
 	if (ret < 0)
 		goto out_free_params;
 



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389572;
	b=S2Ziz75uXpJhP/SfvtC8Fi6pEgRp9queLWsAeNT3G7IYJ5uYG5d5aeW9rw6h0mAEN4uK
	 9yWSIHgyoxgDSrivyQBgjOA/F4NAoHt5v1rRSd0kGuikackVI7Yf5Ifo5FnUhpflIwAwp
	 +e1g/ZlAjlnUpLLMJ/EfxeCPbThb5HF6fIUYD+nxpzG7taUOz616oPm29z5VunhPpmnde
	 VUrs9jfubylTVpixilWDiY8hthyqLoDpUBf332/IMBFtqfP4pMhaTNIRRrAXEvi0t10pL
	 YyjW3t19rMr71NQw0WxDGNutvKORWHRYVk80CG8BJJrbbDpJtuhUBeEGKmrFEu15Xug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389572;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FI8C0KQFjDoFDZStsNT06IwHZgY33hdi3s9OSGcq39M=;
	b=2ZNvAIRimIhDUqaohUSqjcrgien+KSFZj0Rish/e95cI8tv4znZ2paS1/o3qmzyTJGry
	 Rslblgte/hIjrhS6S7HqBgWxG2OF9wi4j7fYukz1JbB1E7PCRK8cYWjoRwcIieIz0VIGf
	 Vipfud3LSuzrTC39jlxPL1efKTV3tnZmKLQ8uN44DyRrGr1zq8Yo4Fh0nhfPTvZbaT0dv
	 B9JAFed40z+IYBC2TBfYov7u9DUpsZ5VWP1VGXHqWwmSjLeIp6D6REMA5kf1b+YJyI7bQ
	 KwxHoe+ePDyuIAoLp98p8VdPzotdX4fgbrjDquK1Vgxayu6wYhYB1q5khv7++FueP7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1JJW6aOh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9822D606A322;
	Fri,  4 Dec 2026 13:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1JJW6aOh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B9761F000C2;
	Fri,  4 Dec 2026 13:06:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389572;
	bh=FI8C0KQFjDoFDZStsNT06IwHZgY33hdi3s9OSGcq39M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1JJW6aOhp88PCcSYr2b2FBl5mQYoZ6B5Bl8aoroj05x1/qQqsly1eWO4BZ3achFft
	 hb254cK9JDCddEX6lLaafRhsgs8/035lSO71EHKHBnTHSrei0m1VRklY2U293yVoEr
	 VbmxpF/PrhOIAa3Trn47oBQyW8We4r2CGRepP7mE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guicai Ma <maguicai@kylinos.cn>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.1 1044/1059] KEYS: Use kfree_sensitive() in keyctl_pkey_e_d_s()
Date: Fri,  4 Dec 2026 19:09:35 +0900
Message-ID: <20261204100711.004417420@linuxfoundation.org>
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

From: Guicai Ma <maguicai@kylinos.cn>

commit f779bd424bf27e17cee57c94f068328be29f3662 upstream.

keyctl_pkey_e_d_s() frees the temporary 'in' and 'out' buffers with
kfree(). For encrypt, decrypt and sign operations these buffers hold
plaintext or other sensitive data.

Free them with kfree_sensitive() instead.

Closes: https://sashiko.dev/#/bug/linux-4199b169-0b8d-4055-9a71-6b5b79e38eb3
Fixes: 00d60fd3b932 ("KEYS: Provide keyctls to drive the new key type ops for asymmetric keys [ver #2]")
Cc: stable@vger.kernel.org
Signed-off-by: Guicai Ma <maguicai@kylinos.cn>
Link: https://lore.kernel.org/r/20261124052849.940005-1-maguicai@kylinos.cn
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/keys/keyctl_pkey.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/security/keys/keyctl_pkey.c
+++ b/security/keys/keyctl_pkey.c
@@ -323,9 +323,9 @@ out_up_key_sem:
 		ret = -EFAULT;
 
 error_out:
-	kfree(out);
+	kfree_sensitive(out);
 error_in:
-	kfree(in);
+	kfree_sensitive(in);
 error_params:
 	keyctl_pkey_params_free(&params);
 	return ret;



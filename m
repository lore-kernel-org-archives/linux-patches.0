Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444310;
	b=GusxOlOVmDNJvljbotTsSbDxByuVcyhoHbsF/Nc/rSDKRe71NuV9bMYC3lSirPdplhWc
	 X1jSzjCV6z0ySHuQT2hacosoR3S1WUo+JxVqkcsbzYnI7ANafrJ02pbkak1mOEAn4tePp
	 hHcOJ5P0v4RpbRAfpSSxo3FNmNRyOdhHMfeMm3BDCNliuQIRobBkg3GTKhRgjczogsJpT
	 t6wP63/rAdG8OfphIbvWQ3J9HceEaZ6dWqexENMYwkknYAwKrqD+E4Ku1VnyN0CimrEb6
	 fh1IbdtI5+kN53IYQ9jbsomdxKKPFy4bx55N7F9lUlYRyo9VvEk92qY3/NkE5Kky+6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6NdshRmMCp4jvvKjMJMir3JAcbsFhdgDWGrLZ5OhFRQ=;
	b=mCXADhaD4XDflZK6v9OAzAec0GBW0uu/f7pDrCQiJpaphQOaq7VFcMpC1uweKKx1mFn7
	 9R67yW4XoJd2U4dhlYg7Syw/wsFe7SGBs0agLUkJe7SOGAKLCOnfJIBE4j3DTvaIjEeSW
	 hVYZFprugX0gN1tWbL53G6ssbhnSxr+0emjEWQI80BSPH1AqMPogeLNuFe89wsDs3VlFB
	 Wk19JH8AlzGJp3VS/Pt1Vgg8XmSWV0wK8JqHaf2YxJnmFpQ3CG/yOndiBz1VJ4lGxyWO7
	 iGCqnEpyLbFjI24ghPVyzUkeOgWI+dG40xeC87u65koj+erXWLZ896ixGs0xktmhBWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RwCOSm1o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B52E606A6B2;
	Wed, 16 Dec 2026 18:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RwCOSm1o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 615B41F00936;
	Wed, 16 Dec 2026 18:05:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444309;
	bh=6NdshRmMCp4jvvKjMJMir3JAcbsFhdgDWGrLZ5OhFRQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RwCOSm1oVBICj6GOngCaVNRHaiwBi75s7BuM3+rQte6rBMZ1CHt9YMp4NAbA6k98F
	 XaPZobHVVjJrh/UFe10EJH8YgiPocXjZSyeYAc7e0dxDnMznvEQHqFKiEQnfXAlnO1
	 sxZulB6WbHRGXaM8ymTe8QhoSOTyfLOl6B43PZbE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kees Cook <keescook@chromium.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 066/540] overflow: Allow non-type arg to type_max() and type_min()
Date: Wed, 16 Dec 2026 15:45:23 +0100
Message-ID: <20261216145247.955982456@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Kees Cook <keescook@chromium.org>

[ Upstream commit bd1ebf2467f9c5d157bec7b025e83f8ffdae1318 ]

A common use of type_max() is to find the max for the type of a
variable. Using the pattern type_max(typeof(var)) is needlessly
verbose. Instead, since typeof(type) == type we can just explicitly
call typeof() on the argument to type_max() and type_min(). Add
wrappers for readability.

We can do some replacements right away:

$ git grep '\btype_\(min\|max\)(typeof' | wc -l
11

Link: https://lore.kernel.org/r/20240301062221.work.840-kees@kernel.org
Signed-off-by: Kees Cook <keescook@chromium.org>
Stable-dep-of: ccdf17db1bca ("selinux: reject a 65535-byte xfrm context that ctx_len cannot hold")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/overflow.h | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/include/linux/overflow.h b/include/linux/overflow.h
index e1e1c29abb561..4d8036015b7e9 100644
--- a/include/linux/overflow.h
+++ b/include/linux/overflow.h
@@ -31,8 +31,10 @@
  * credit to Christian Biere.
  */
 #define __type_half_max(type) ((type)1 << (8*sizeof(type) - 1 - is_signed_type(type)))
-#define type_max(T) ((T)((__type_half_max(T) - 1) + __type_half_max(T)))
-#define type_min(T) ((T)((T)-type_max(T)-(T)1))
+#define __type_max(T) ((T)((__type_half_max(T) - 1) + __type_half_max(T)))
+#define type_max(t)	__type_max(typeof(t))
+#define __type_min(T) ((T)((T)-type_max(T)-(T)1))
+#define type_min(t)	__type_min(typeof(t))
 
 /*
  * Avoids triggering -Wtype-limits compilation warning,
@@ -130,10 +132,10 @@ static inline bool __must_check __must_check_overflow(bool overflow)
 
 #define __overflows_type_constexpr(x, T) (			\
 	is_unsigned_type(typeof(x)) ?				\
-		(x) > type_max(typeof(T)) :			\
+		(x) > type_max(T) :				\
 	is_unsigned_type(typeof(T)) ?				\
-		(x) < 0 || (x) > type_max(typeof(T)) :		\
-	(x) < type_min(typeof(T)) || (x) > type_max(typeof(T)))
+		(x) < 0 || (x) > type_max(T) :			\
+	(x) < type_min(T) || (x) > type_max(T))
 
 #define __overflows_type(x, T)		({	\
 	typeof(T) v = 0;			\
-- 
2.53.0




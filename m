Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916737;
	b=dBdDHwzxR3bLcQHIKwkJ9RiZnaifP8b+A0C2yqME8STHmPNh9PL7W+e10YcwE4LBYeZT
	 lneENfhAJM0JjQhPg888K3O5BKTZAtMJ6+p7PgeCeK3K0p0lSq6KWKbMkSOapx7Bal8sG
	 kIEd7rO22AYsQj5YqM4UNQlvCbJ6Db2FkWJ4h1Yipg2lX61VrAsO66lww4AvCJE9JvJuX
	 zvxgKbdruVg1/bHmZYqYnOKEdkh9OmIch7jkW/vqNbfCpWtXsfKsFkHbb8oaVsUaJkoia
	 lGfajLRDldJ40mCkxF9m5GDVKbL0jHMt2vOfHWmBXSdP5io3DhiW6+nYGea2k6noo0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916737;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qy54elg9KF4QHk67IeMcbpHc6N7bVKzwACQEusIDCRI=;
	b=pL1YeKmTDA06Ys3RiBlYeGJisydsbO5rkLHcjOS1YPcj1DpubhZIpz4/RrnGPwZaEIG3
	 AYpBvvrteuWTqIhM2itf4CJlGYHChXlRSvMKkexSF+XGzLmO2z9r69QTLcj7+Eqo6Eu3w
	 wi+MkWum1R0THuLT6cnxWVM+a+V09DNyBbT997k9XIG/CutL3ChE5WiOT343UEYiGCnBt
	 fspdpbwrK0TWfvJOOvRGVSOyneEFkAqup4winFJbeOJB/OTU4q3yFYUP+y08Ug6sR+/K3
	 rC2nGZgHuktKc/SfZP6kD4lh/CjkCO6xx4/CvzlBEBU5WVZhuCUmgDeN1vptiWTb8xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YXY5vHOB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C1F606A31A;
	Thu, 10 Dec 2026 15:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YXY5vHOB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47A591F0092B;
	Thu, 10 Dec 2026 15:32:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916736;
	bh=qy54elg9KF4QHk67IeMcbpHc6N7bVKzwACQEusIDCRI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YXY5vHOBVVz4614oVAa0shIwe5BISqcglVr6QBnV/o48ls6I6/OY6OL0h8xXJMfrw
	 2C50wKvk1zGiae3S/MISYg7cf1pb9+ZqDqTdmO86pQaOTARotVZurtjkLdREd+IJX4
	 8odC6eV3AFMW0X9XvNL1ivuU+V7hD7J5NFCI743E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Masahiro Yamada <masahiroy@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 432/502] kbuild: refactor cc-option-yn, cc-disable-warning, rust-option-yn macros
Date: Thu, 10 Dec 2026 14:39:40 +0100
Message-ID: <20261210134034.607673216@linuxfoundation.org>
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

From: Masahiro Yamada <masahiroy@kernel.org>

commit b55da84759c8c21ec0c7441c519fc1d07dc4c65c upstream.

cc-option-yn and cc-disable-warning duplicate the compile command seen
a few lines above. These can be defined based on cc-option.

I also refactored rustc-option-yn in the same way, although there are
currently no users of it.

Signed-off-by: Masahiro Yamada <masahiroy@kernel.org>
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Reviewed-by: Nathan Chancellor <nathan@kernel.org>
Link: https://lore.kernel.org/r/20241009102821.2675718-1-masahiroy@kernel.org
Signed-off-by: Miguel Ojeda <ojeda@kernel.org>
[nathan: Drop rust-option-yn hunk, it does not exist in this tree]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 scripts/Makefile.compiler | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/scripts/Makefile.compiler b/scripts/Makefile.compiler
index 92be0c9a13eeb..2d40a7b3cf10d 100644
--- a/scripts/Makefile.compiler
+++ b/scripts/Makefile.compiler
@@ -53,13 +53,11 @@ cc-option = $(call __cc-option, $(CC),\
 
 # cc-option-yn
 # Usage: flag := $(call cc-option-yn,-march=winchip-c6)
-cc-option-yn = $(call try-run,\
-	$(CC) -Werror $(KBUILD_CPPFLAGS) $(KBUILD_CFLAGS) $(1) -c -x c /dev/null -o "$$TMP",y,n)
+cc-option-yn = $(if $(call cc-option,$1),y,n)
 
 # cc-disable-warning
 # Usage: cflags-y += $(call cc-disable-warning,unused-but-set-variable)
-cc-disable-warning = $(call try-run,\
-	$(CC) -Werror $(KBUILD_CPPFLAGS) $(KBUILD_CFLAGS) -W$(strip $(1)) -c -x c /dev/null -o "$$TMP",-Wno-$(strip $(1)))
+cc-disable-warning = $(if $(call cc-option,-W$(strip $1)),-Wno-$(strip $1))
 
 # gcc-min-version
 # Usage: cflags-$(call gcc-min-version, 70100) += -foo
-- 
2.53.0




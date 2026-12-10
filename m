Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916620;
	b=nNRCQ2yJ58y+UGwcHBOTpkWcZbSwuPL2MZvWqJuiVvDHu8m20QvKHHUhKMTx8wK7hWbE
	 VWGOoOgZ09aJTKOrkPRrO2niiU32qO9ZbxBE7bVsZzy18c4WnX0rUHuaCpEhahDWhmQTb
	 liySxIxRGqd32MyqPin0tVhgkrrCC4JxnvJ4r+BxMTfInHVn9D4ZwiBYL52UdPjBiM6WP
	 4XuVQaj1WbfF+/kWImnva4xxXgCZEZQ6qd1xnUOGFmOPKy1xKldWMhI5B/2rMcCxbwnQF
	 lW+LCY0ZMDGYpDftCeakj8zqQOnssdxB9y6IdLhdEXHbJYi8jiGxtci4wdCQV+26fUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916620;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ERugbSKyfmR6FQbykoME57Q0ALi5eA4NI9RNad/FJIY=;
	b=DuKN3Va5FMik9miyMPb/O930c//BEFYIjbbygg7j2unfwmdiq92DcydNCvEfUAtY8PNQ
	 1EZGJnIgiIf4EzQq1GIKkn9X9opOAPRXvtUyg9gAu09WRn3J/pYrHdeEBN9MuPLXu57Mz
	 lB6bLUJHtUoW+HR36jrual+fswRAItSYlf0yV1hQTCMXR42rf5fz4E4BTVXlN4eEgEWoB
	 D3Ylg4t2iatCDrtaF915AaMG5N+KzNlNBEMoG+vG9lx1pOyhtLD2NY/AMUtJ/CeD9yatX
	 x6aqSj2E90pkzeU9AhfA4DItFP4n8fI57CBrson1AYtQDgqFtjqSOgREFBid9V4evTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hBsmwhRd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E28B606A32D;
	Thu, 10 Dec 2026 15:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hBsmwhRd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C8321F00A06;
	Thu, 10 Dec 2026 15:30:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916620;
	bh=ERugbSKyfmR6FQbykoME57Q0ALi5eA4NI9RNad/FJIY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hBsmwhRdycZE2fbTKzcXvwZypO4a1kc+WoUwaJCrd0gxAhoLK2F7tun2Sh6C1ygdw
	 nFtJ4pJpqa+B8YxiPwETajEKJSi60eVvXASw4kqBEGowU4q1Trn+tCKF5R/4y9DpiW
	 AXppb0P05mu1T3OxbOmD1yw8XSGrUlyj4NzPUS3k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Masahiro Yamada <masahiroy@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Stephen Rothwell <sfr@canb.auug.org.au>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 433/502] Make cc-option work correctly for the -Wno-xyzzy pattern
Date: Thu, 10 Dec 2026 14:39:41 +0100
Message-ID: <20261210134034.631162476@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Linus Torvalds <torvalds@linux-foundation.org>

commit 550ccb178de2f379f5e1a1833dd6f4bdafef4b68 upstream.

This is the follow-up to commit a79be02bba5c ("Fix mis-uses of
'cc-option' for warning disablement") where I mentioned that the best
fix would be to just make 'cc-option' a bit smarter, and work for all
compiler options, including the '-Wno-xyzzy' pattern that it used to
accept unknown options for.

It turns out that fixing cc-option is pretty straightforward: just
rewrite any '-Wno-xyzzy' option pattern to use '-Wxyzzy' instead for
testing.

That makes the whole artificial distinction between 'cc-option' and
'cc-disable-warning' go away, and we can happily forget about the odd
build rule that you have to treat compiler options that disable warnings
specially.

The 'cc-disable-warning' helper remains as a backwards compatibility
syntax for now, but is implemented in terms of the new and improved
cc-option.

Acked-by: Masahiro Yamada <masahiroy@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Stephen Rothwell <sfr@canb.auug.org.au>
Cc: Thomas Weißschuh <linux@weissschuh.net>
Cc: Nathan Chancellor <nathan@kernel.org>
Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 scripts/Makefile.compiler | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/scripts/Makefile.compiler b/scripts/Makefile.compiler
index 2d40a7b3cf10d..e0685c025b751 100644
--- a/scripts/Makefile.compiler
+++ b/scripts/Makefile.compiler
@@ -43,7 +43,7 @@ as-instr = $(call try-run,\
 # __cc-option
 # Usage: MY_CFLAGS += $(call __cc-option,$(CC),$(MY_CFLAGS),-march=winchip-c6,-march=i586)
 __cc-option = $(call try-run,\
-	$(1) -Werror $(2) $(3) -c -x c /dev/null -o "$$TMP",$(3),$(4))
+	$(1) -Werror $(2) $(3:-Wno-%=-W%) -c -x c /dev/null -o "$$TMP",$(3),$(4))
 
 # cc-option
 # Usage: cflags-y += $(call cc-option,-march=winchip-c6,-march=i586)
@@ -57,7 +57,7 @@ cc-option-yn = $(if $(call cc-option,$1),y,n)
 
 # cc-disable-warning
 # Usage: cflags-y += $(call cc-disable-warning,unused-but-set-variable)
-cc-disable-warning = $(if $(call cc-option,-W$(strip $1)),-Wno-$(strip $1))
+cc-disable-warning = $(call cc-option,-Wno-$(strip $1))
 
 # gcc-min-version
 # Usage: cflags-$(call gcc-min-version, 70100) += -foo
-- 
2.53.0




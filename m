Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917880;
	b=jRWeJK/5up1yVDcEH14H19NlCRlTVNOV+JTZqyEDzsFJGSe3HlCl24j71bf/YZqClboO
	 LyEEOPIn9qADEUZaZWHGWIWWdTQxmdDRvcQippTLWXx8UO99y0F3RKYnBgwYsX0r9+SRQ
	 OeFHnY2GCoKWb4me0E28cm9sD2kstwt690x/hady4uXOdOY11iEqAA06Dth5DJVMngB5U
	 5FETGUETAurhHUsX5CrQgnMj0igofQPX7vPG8eqEH4FpeOgKMNoMOO0Yhvf4TZE7kgD5g
	 fG96ed43LA0i7t+jGe7IaztXBV1b9DBykQ5hTat2EiwVLX9bX74bolwACLV0EC4g3XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917880;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PErfFykn7YPI/FcpleoNDhhrmrv0z7tInhkmBXKJKmM=;
	b=5VvVJO+jX6YLGtm6YbdhVJ0Hv9SkxrnstdwWqlfhxchdh6netu8GDh8KLaHvk+kOrdgm
	 cg2viYt9FlaxLlRH9FUtOmgxapfTfg5Zb8WT4ztoPDB8t4dYeO6oR8nI6amRpLrva1gq+
	 Jl0DtbryxoELv4TC+dX4XNpF8mjbk6ca+vdmofod1i948WLLzho6rSMKZ/WFcn1suYf9G
	 DNLVFQ8/pZQOzZKPFR8sVyKEU0aZ/GMjNKa5f71BZ30HE2saSnA7Surh27pHLCHWXCJ/U
	 p7d3hSU5Pjc+jUZ1vJV+VIvBGrC3GT31D1jOS1//CbkFvm9dRudbD5yPzRcor8MwSEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="O/j2mMxN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACC1606A31A;
	Thu, 10 Dec 2026 15:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O/j2mMxN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73FBA1F0092B;
	Thu, 10 Dec 2026 15:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917880;
	bh=PErfFykn7YPI/FcpleoNDhhrmrv0z7tInhkmBXKJKmM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O/j2mMxNOXHRvsRe0/S7t5LxfTeOojA4F3WgZ2BXet+EewuEUwNpvplR9tbna9jsb
	 S3s0UH9GY0L3FBgNYFE00SU2m066UxQ6VWW92fCXHW9JJhcY5RucAhswAgeDlw9x8M
	 n8wmpHGi5ej5unNennjS/jmcxLsD+JO2tGngZuwE=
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
Subject: [PATCH 6.1 385/443] Make cc-option work correctly for the -Wno-xyzzy pattern
Date: Thu, 10 Dec 2026 14:39:48 +0100
Message-ID: <20261210134030.318715903@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 21c2808e47ead..30b702f03d8b5 100644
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




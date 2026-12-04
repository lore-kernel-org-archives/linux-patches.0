Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387611;
	b=Jy2tMQfr6f5byC4fOnlJrxFXU6Kkv0GWOq6v3zv5W9ODpciyMJuE8dXmuEY0D0PvbLLv
	 E0jk55ZDsmSMHFYPjJMBmTkHqjtXducizvRoaqRjLBxdK+XqHdDZ9Bzl1A/BE4skpEEB1
	 nS0psxCUoRhLzZyqExae58Ao6d0FH1mFaTLlf8TdnKsv0U9Cfh7NZpVSGu/5x8Ja5E61y
	 zr6AyxifCfZFgnUWCsiUIiGTjLrOqSxC5tK81AJURSlI4qVBmdMMl6kgbp5RgMg8slmX9
	 U7yHCdC27AByFf6ZrN+0CPCqDIcippRsc0k57sHsPYB3nMGn+gnygo/CZrjxJHdL/Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387611;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I5tPERUOHY5PWgsVFTfgoVeTqyCJKMq6X3BKJRwM5Vw=;
	b=IG8k9EUUtTgAHlR+5FAH1g0dok8Cg8c7hJZI6OTaHV+gRS3sIhZkjo/cg3S3qBNzniu7
	 5DUL/l/K3sADAWGWDmQ8e37kXl+RvHLSJWpKYbGnTrl8OOXQ/v89ISrXC9NWCq2nF4FFM
	 v/XCsAXOnBCZxIeMwPR/+ohwJfrdbmYTn1s4a6/K8Roavq6Rxfafy7KTmvvR6OthYOePg
	 T7HFkh+ti2llOpgTC+H2+fq6ZIZZLHb9did+kdwugXmO1ULIhP3o97q9v/WD8bbclrR5t
	 XiobGd5E46NA0a+AY328LO+tE7LzfsK883pUs1PfnCLTYdujLYqrTO77ZWFeIt3Gv8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DEvQBARV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8865F606A322;
	Fri,  4 Dec 2026 12:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DEvQBARV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F01BC1F00897;
	Fri,  4 Dec 2026 12:33:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387611;
	bh=I5tPERUOHY5PWgsVFTfgoVeTqyCJKMq6X3BKJRwM5Vw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DEvQBARVA0ARjdl+0aLW/3prc80jM5MfuSYV8COSHcKjVIxuRmBh1CxNCuELujgnd
	 i6ZPYV6nBIpbQ/L81D4/GXcs5/1ZenZMmPkMkCaruoTkFn7Gg+b/xTpSlTGuBYGoIB
	 OjvDonBN1l8eijyxC6MZoon/k6o6l2aH2TUiiADU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0315/1059] perf build: Clean libperf-gtk.so in make clean
Date: Fri,  4 Dec 2026 18:57:26 +0900
Message-ID: <20261204100652.431609737@linuxfoundation.org>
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

From: Ian Rogers <irogers@google.com>

[ Upstream commit fb0da4af899ab1d6a66d29b21189bda3c68c2ce0 ]

When GTK support was made opt-in (first via GTK2=1 and recently ported
to GTK4=1), $(OUTPUT)libperf-gtk.so is only added to ALL_PROGRAMS when
GTK4 is defined. As a result, running 'make clean' without GTK4=1 does
not remove $(OUTPUT)libperf-gtk.so.

Add $(OUTPUT)libperf-gtk.so explicitly to the core-progs clean list so
it is always removed by 'make clean'.

Fixes: 4751bddd3f983af2 ("perf tools: Make GTK2 support opt-in")
Closes: https://lore.kernel.org/linux-perf-users/CAP-5=fV6+mzN3Lf_mCAJ4aP42JFZsF55ekvt8XrX505xOWwrmA@mail.gmail.com/
Reported-by: Ian Rogers <irogers@google.com>
Assisted-by: Antigravity:gemini-3.1-pro
Signed-off-by: Ian Rogers <irogers@google.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
[ sashal: kept the single-line core-progs clean rule and appended $(OUTPUT)libperf-gtk.so, since the context line is not split with a backslash continuation here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/Makefile.perf | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
index a432e59afc42a..b1264be032d45 100644
--- a/tools/perf/Makefile.perf
+++ b/tools/perf/Makefile.perf
@@ -1093,7 +1093,7 @@ clean:: $(LIBTRACEEVENT)-clean $(LIBAPI)-clean $(LIBBPF)-clean $(LIBSUBCMD)-clea
 	$(call QUIET_CLEAN, core-objs)  $(RM) $(LIBPERF_A) $(OUTPUT)perf-archive $(OUTPUT)perf-iostat $(LANG_BINDINGS)
 	$(Q)find $(or $(OUTPUT),.) -name '*.o' -delete -o -name '\.*.cmd' -delete -o -name '\.*.d' -delete
 	$(Q)$(RM) $(OUTPUT).config-detected
-	$(call QUIET_CLEAN, core-progs) $(RM) $(ALL_PROGRAMS) perf perf-read-vdso32 perf-read-vdsox32 $(OUTPUT)$(LIBJVMTI).so
+	$(call QUIET_CLEAN, core-progs) $(RM) $(ALL_PROGRAMS) perf perf-read-vdso32 perf-read-vdsox32 $(OUTPUT)$(LIBJVMTI).so $(OUTPUT)libperf-gtk.so
 	$(call QUIET_CLEAN, core-gen)   $(RM)  *.spec *.pyc *.pyo */*.pyc */*.pyo $(OUTPUT)common-cmds.h TAGS tags cscope* $(OUTPUT)PERF-VERSION-FILE $(OUTPUT)FEATURE-DUMP $(OUTPUT)util/*-bison* $(OUTPUT)util/*-flex* \
 		$(OUTPUT)util/intel-pt-decoder/inat-tables.c \
 		$(OUTPUT)tests/llvm-src-{base,kbuild,prologue,relocation}.c \
-- 
2.53.0




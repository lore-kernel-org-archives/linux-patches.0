Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384935;
	b=zRMJNbaXhQPwVYvIbXOS9kRuotFAHUOxMeoy+SNLP9ml7ReOUlWi0Ysdlhc4n+NWWLKL
	 nG0+GAdykyQQGXaJsoW7A8H964WJP56IGbp/QIWOmBk9ztaPwh7lkezJntyABDQ9MRfGq
	 9adWOWyy49TAeIgJjkxFgrKXEpmvm8AdE9wdvbEJcI6rXVxqa3TN/d5Fi94wcXO8OfDvN
	 L2KVIHkyA5QoAJw6ZwB3/IS2CumGSx55KiQAerMbBNW5oUNOMJ27mTPDU3qtJyt9obrSr
	 9TqTWl2hpCOlNmyZrKBEZSAszumEVZtscbcIn9JYO5ZZQAbW0HwfkiRwIlOwnRj7lSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384935;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BAIEyoZXz+226vmks7K38fjm2DSxB41lv/iWqnA3fQM=;
	b=BLD+whaQ8ja16p0YaJto45KxerL3dIS/YUnojb99sNqATXFyKZ8b9xoCQ6L2McCh0n6v
	 dXZO7JJwLmXA6F1z24prPNOhcXnObbN3+2x2wfOmp845Ip9Ek8Gek/wwZVGPAns9lz9Z/
	 G3zakTS191ubl8KFXVBJD5sfcQ1ahWDC5HTG1IdD4Bw+vt+562wqGJcaEqSTrgXqIqBhQ
	 QVxGBt5ov+G1udwQHouX4uiOqV8BG5qpZSTZb0PivlcjQnoNUbZy76C65Ow/bzQU3vTe4
	 3eToj+tOloXvQXBRDROgR8AGL16SK2kLjmpR526ePH3Ge0eRQoHnmSBX2Y28rFAnyzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NnOzKIQT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFB3606A33A;
	Fri,  4 Dec 2026 11:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NnOzKIQT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F2241F000C2;
	Fri,  4 Dec 2026 11:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384935;
	bh=BAIEyoZXz+226vmks7K38fjm2DSxB41lv/iWqnA3fQM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NnOzKIQTXlVwwUAdATLXNLVkXVWQ7VLi0SyYOZ5mmWVw2U/R2mLV4k0GEgVp/rmtO
	 QlM22PlEMASaO+CjLaFEnSn2Znm9HXqtAM5q/Fxi+y+Oog77+q2DufZt9Fkx4BKBJJ
	 dem0gWwBrsryvzq4C9fc9Bfm2+NyrCxhfmfiC+Do=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0353/1167] perf build: Clean libperf-gtk.so in make clean
Date: Fri,  4 Dec 2026 18:56:20 +0900
Message-ID: <20261204100711.187164018@linuxfoundation.org>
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
[ sashal: adjusted the core-progs clean line, which is a single long line in this tree rather than wrapped, by appending $(OUTPUT)libperf-gtk.so to the end. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/Makefile.perf | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
index ff72a0d9dea0c..36195f5013e5a 100644
--- a/tools/perf/Makefile.perf
+++ b/tools/perf/Makefile.perf
@@ -1158,7 +1158,7 @@ clean:: $(LIBAPI)-clean $(LIBBPF)-clean $(LIBSUBCMD)-clean $(LIBSYMBOL)-clean $(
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




Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914079;
	b=a74f2mgn4+dkN9jJQvVigFsVsjUlYwHlxYLz5A3oocOohLOb/X8M8YhI3ZGjAyB58E2S
	 QNR/dkLT5iBRJKJkTTdZUh+xLp8Et7FCe9jxEYS8x3x9fLv0rtPWchyhPP12vQbSVCXsS
	 aQOT/wY4nH5so7sfChF84ncBOo67KOL1Ood1U56knU+hJjiMlufbB/qUuMsKg00D963jA
	 QrCPdWNZ0PcUyODuT3fLcFVfNFaSAqj1UHNlXX8TJSRWFfxAh/ew/P2FMzX3Erq9mlniX
	 p+TgcdIDVA7C1/lP2DOnNhTqlhwlV64fldIMe9DgH7KIDfxv2smkyZSsi56s25W1N3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914079;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eC6zzOVBqJkky+Dj46RTEnFOBAUO6igXfh5tG0IA7RI=;
	b=NRn/1WZTqycLEFJI7c3gLvTPANSODfzAn0OfeUN5tTTedKkjGp+Wlg180r5/8RffKK9Z
	 VBNIQVtqFOzjp24wlF5WsuG4eWks0VJ3z4xrJNZi/rfUoYuL+aQvb47NdAMfaNu4kv2ce
	 9XQOJ0fFP21Hf1JgUpdA7GQIKuvHtFUOfV0KckSxrou7m6Na+hliv4NYKZOTmrS6Cd6rV
	 H5ExtoEzsuOBGk/c5ff/+rBWL5+qiNL1JFgPw8Iyyp5XVWncwVmeBBA8MWrsvUIbL098b
	 0SlUH3sGHDpve54I463Sg5IJnzUoDGtVJTdPO+vfsEPVKed6UN/d9aKN+gXec+fKM3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uR9bD4iw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E5A606A31A;
	Thu, 10 Dec 2026 14:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uR9bD4iw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDAE41F0092B;
	Thu, 10 Dec 2026 14:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914079;
	bh=eC6zzOVBqJkky+Dj46RTEnFOBAUO6igXfh5tG0IA7RI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uR9bD4iwy0tTBKg11k6NBk6rU9mJTXz/Bbi9WO2SPLji0/5n1y3NVywL+fg5sQrtB
	 q66GUxYQHoM8BYbWWUtdgVoS+DHsahVTEjYCVJyqsksBoZbKSzU70wy/KPovcWOn1t
	 4GeoMdIOd73Eb4Ldp6RLdJHpFCZQBOhhbMvTkLOk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shivank Garg <shivankg@amd.com>,
	David Hildenbrand <david@redhat.com>,
	Oscar Salvador <osalvador@suse.de>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Alistair Popple <apopple@nvidia.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Ingo Molnar <mingo@redhat.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Kan Liang <kan.liang@linux.intel.com>,
	Marc Rutland <mark.rutland@arm.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Namhyung kim <namhyung@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 101/592] mm: use folio_expected_ref_count() helper for reference counting
Date: Thu, 10 Dec 2026 14:32:52 +0100
Message-ID: <20261210134034.955923082@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Shivank Garg <shivankg@amd.com>

[ Upstream commit a984f16fba2cbadfd8f3310cf506a484dc5bdeb6 ]

Replace open-coded folio reference count calculations with the
folio_expected_ref_count().

No functional changes intended.

Link: https://lkml.kernel.org/r/20250611052706.515408-2-shivankg@amd.com
Signed-off-by: Shivank Garg <shivankg@amd.com>
Acked-by: David Hildenbrand <david@redhat.com>
Reviewed-by: Oscar Salvador <osalvador@suse.de>
Cc: Adrian Hunter <adrian.hunter@intel.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>
Cc: Kan Liang <kan.liang@linux.intel.com>
Cc: Marc Rutland <mark.rutland@arm.com>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Namhyung kim <namhyung@kernel.org>
Cc: Oleg Nesterov <oleg@redhat.com>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Stable-dep-of: d369ba5a46c6 ("mm/memfd: handle GUP pins more reliably when write-sealing")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/memfd.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/mm/memfd.c b/mm/memfd.c
index e41dd806ac502..5ca501e505ea7 100644
--- a/mm/memfd.c
+++ b/mm/memfd.c
@@ -31,8 +31,7 @@
 
 static bool memfd_folio_has_extra_refs(struct folio *folio)
 {
-	return folio_ref_count(folio) - folio_mapcount(folio) !=
-	       folio_nr_pages(folio);
+	return folio_ref_count(folio) != folio_expected_ref_count(folio);
 }
 
 static void memfd_tag_pins(struct xa_state *xas)
-- 
2.53.0




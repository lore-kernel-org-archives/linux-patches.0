Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916549;
	b=aZdfXdWDXPMi7DYb2lLAmZffNB1aA4Wr2zQljFGMkK70kdgy2ohkEm7I3O7RfQdORRSz
	 pkFJxB2W1wN+phXQZXFwWN3sG2cJ9rUOj0oyllPyhNtzqfThQH1o/8Lp2gpmWoLJP+TZZ
	 245HCW98NaDJvKr65wHyxAc24m8i3T0iMd1OtlYPxUa1gDt0OmCryQX5cYP8TuigKpQRd
	 WOlqwhLvLSHOCX6YfSYF2ySMGt02049dhoxmCtStZ5f/Nj8cCR27BfrjfKDmwYmczwU/J
	 18nXNpiMJyrcGvd4qr833mjJETKAjkJrVo/cNN7TfqvC4ljQqkGBXIo3ksazc7mmmlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916549;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pV3zAeehm444wBgEdmLDFeGaq9NMu9rsXbjuetFsk5w=;
	b=muf4oPZP4BsGON0Gm9FWWuhTYko5bwuME6ScC/FCrYbmkS3wLfB6AKqAluYY/olzVUu8
	 YY2gONZdKS5nK2T+ZN2F1iojpl+Nwbydr03rx8O/0TEeBzcBftFTd1XJqXPLRbBjOFCfK
	 KjbdmJ6tuBXyD3LwrxgglQzQFUSCNvhY35uTlbfoLelAF+1sEp7hxU2Q/C0gLe3Bdi454
	 cDGekOhE8BJwQ/TrP3Isa/gEQMteExEK+VCorQPtu+JYZUpghZBAS6G5lfxj/Rm5yu3k4
	 Db5Nxt9cCo18DBBxVQHIbfNw6LgaKqSNNBYEqqFc/teQVNKRz/v753j7hngiQVToZGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bsz2SmaR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB5D606A325;
	Thu, 10 Dec 2026 15:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bsz2SmaR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF58A1F00A11;
	Thu, 10 Dec 2026 15:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916549;
	bh=pV3zAeehm444wBgEdmLDFeGaq9NMu9rsXbjuetFsk5w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bsz2SmaRYUj2grLLp5I/LhP6ZTV6KJ/66mw7pLZwYkI6abbeAfb4bDNQwcGrcozgb
	 1Xl6Llb49++6ZtTXMahZ+suNVk+j2IT94ZqqlGIVeBiiGSCQ13FyNHZ1sshHtszq2x
	 +lJ+DXnBhHrGiTxeiHGoFAnU4A1M0WYVOitYeaks=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shung-Hsi Yu <shung-hsi.yu@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 415/502] Revert "selftests/bpf: Update tests for new ct zone opts for nf_conntrack kfuncs"
Date: Thu, 10 Dec 2026 14:39:23 +0100
Message-ID: <20261210134034.184560736@linuxfoundation.org>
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

From: Shung-Hsi Yu <shung-hsi.yu@suse.com>

Since 6.6.162, bpf_nf/xdp-ct and bpf_nf/tc-bpf-ct fail because
test_bpf_nf.bpf.o can no longer be loaded:

  failed to resolve CO-RE relocation <byte_off> [138] struct bpf_ct_opts___new.ct_zone_id (0:4 @ offset 10)
  libbpf: prog 'nf_xdp_ct_test': failed to load: -22

Upstream commit a87f34e742d2 ("selftests/bpf: Update tests for new ct
zone opts for nf_conntrack kfuncs") was backported to both branches as a
Stable-dep-of 5e8c349bc8d7 ("selftests/bpf: Fix flaky bpf_nf test when
random NAT port is 0"), but the kernel feature it exercises,
ece4b2969041 ("net: netfilter: Make ct zone opts configurable for bpf ct
helpers"), only exists since v6.10.

Reverts 6.6.y commit 0ba57948dc23a01d3f43bfb15ee49d4654817fdc to fix the
failure.

Signed-off-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/testing/selftests/bpf/config            |   1 -
 .../testing/selftests/bpf/prog_tests/bpf_nf.c |   7 --
 .../testing/selftests/bpf/progs/test_bpf_nf.c | 108 ------------------
 3 files changed, 116 deletions(-)

diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index 9b6ed235c12c4..5751614aef6a5 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -76,7 +76,6 @@ CONFIG_NETFILTER_XT_MATCH_STATE=y
 CONFIG_NETFILTER_XT_TARGET_CT=y
 CONFIG_NF_CONNTRACK=y
 CONFIG_NF_CONNTRACK_MARK=y
-CONFIG_NF_CONNTRACK_ZONES=y
 CONFIG_NF_DEFRAG_IPV4=y
 CONFIG_NF_DEFRAG_IPV6=y
 CONFIG_NF_NAT=y
diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_nf.c b/tools/testing/selftests/bpf/prog_tests/bpf_nf.c
index fad98f01e2c06..f80660c00a1a7 100644
--- a/tools/testing/selftests/bpf/prog_tests/bpf_nf.c
+++ b/tools/testing/selftests/bpf/prog_tests/bpf_nf.c
@@ -110,7 +110,6 @@ static void test_bpf_nf_ct(int mode)
 
 	ASSERT_EQ(skel->bss->test_einval_bpf_tuple, -EINVAL, "Test EINVAL for NULL bpf_tuple");
 	ASSERT_EQ(skel->bss->test_einval_reserved, -EINVAL, "Test EINVAL for reserved not set to 0");
-	ASSERT_EQ(skel->bss->test_einval_reserved_new, -EINVAL, "Test EINVAL for reserved in new struct not set to 0");
 	ASSERT_EQ(skel->bss->test_einval_netns_id, -EINVAL, "Test EINVAL for netns_id < -1");
 	ASSERT_EQ(skel->bss->test_einval_len_opts, -EINVAL, "Test EINVAL for len__opts != NF_BPF_CT_OPTS_SZ");
 	ASSERT_EQ(skel->bss->test_eproto_l4proto, -EPROTO, "Test EPROTO for l4proto != TCP or UDP");
@@ -129,12 +128,6 @@ static void test_bpf_nf_ct(int mode)
 	ASSERT_EQ(skel->bss->test_exist_lookup_mark, 43, "Test existing connection lookup ctmark");
 	ASSERT_EQ(skel->data->test_snat_addr, 0, "Test for source natting");
 	ASSERT_EQ(skel->data->test_dnat_addr, 0, "Test for destination natting");
-	ASSERT_EQ(skel->data->test_ct_zone_id_alloc_entry, 0, "Test for alloc new entry in specified ct zone");
-	ASSERT_EQ(skel->data->test_ct_zone_id_insert_entry, 0, "Test for insert new entry in specified ct zone");
-	ASSERT_EQ(skel->data->test_ct_zone_id_succ_lookup, 0, "Test for successful lookup in specified ct_zone");
-	ASSERT_EQ(skel->bss->test_ct_zone_dir_enoent_lookup, -ENOENT, "Test ENOENT for lookup with wrong ct zone dir");
-	ASSERT_EQ(skel->bss->test_ct_zone_id_enoent_lookup, -ENOENT, "Test ENOENT for lookup in wrong ct zone");
-
 end:
 	if (client_fd != -1)
 		close(client_fd);
diff --git a/tools/testing/selftests/bpf/progs/test_bpf_nf.c b/tools/testing/selftests/bpf/progs/test_bpf_nf.c
index a1b1a5f121d44..2befc824eeca1 100644
--- a/tools/testing/selftests/bpf/progs/test_bpf_nf.c
+++ b/tools/testing/selftests/bpf/progs/test_bpf_nf.c
@@ -9,14 +9,10 @@
 #define EINVAL 22
 #define ENOENT 2
 
-#define NF_CT_ZONE_DIR_ORIG (1 << IP_CT_DIR_ORIGINAL)
-#define NF_CT_ZONE_DIR_REPL (1 << IP_CT_DIR_REPLY)
-
 extern unsigned long CONFIG_HZ __kconfig;
 
 int test_einval_bpf_tuple = 0;
 int test_einval_reserved = 0;
-int test_einval_reserved_new = 0;
 int test_einval_netns_id = 0;
 int test_einval_len_opts = 0;
 int test_eproto_l4proto = 0;
@@ -26,11 +22,6 @@ int test_eafnosupport = 0;
 int test_alloc_entry = -EINVAL;
 int test_insert_entry = -EAFNOSUPPORT;
 int test_succ_lookup = -ENOENT;
-int test_ct_zone_id_alloc_entry = -EINVAL;
-int test_ct_zone_id_insert_entry = -EAFNOSUPPORT;
-int test_ct_zone_id_succ_lookup = -ENOENT;
-int test_ct_zone_dir_enoent_lookup = 0;
-int test_ct_zone_id_enoent_lookup = 0;
 u32 test_delta_timeout = 0;
 u32 test_status = 0;
 u32 test_insert_lookup_mark = 0;
@@ -54,17 +45,6 @@ struct bpf_ct_opts___local {
 	s32 netns_id;
 	s32 error;
 	u8 l4proto;
-	u8 dir;
-	u8 reserved[2];
-};
-
-struct bpf_ct_opts___new {
-	s32 netns_id;
-	s32 error;
-	u8 l4proto;
-	u8 dir;
-	u16 ct_zone_id;
-	u8 ct_zone_dir;
 	u8 reserved[3];
 } __attribute__((preserve_access_index));
 
@@ -240,97 +220,10 @@ nf_ct_test(struct nf_conn *(*lookup_fn)(void *, struct bpf_sock_tuple *, u32,
 	}
 }
 
-static __always_inline void
-nf_ct_opts_new_test(struct nf_conn *(*lookup_fn)(void *, struct bpf_sock_tuple *, u32,
-						 struct bpf_ct_opts___new *, u32),
-		    struct nf_conn *(*alloc_fn)(void *, struct bpf_sock_tuple *, u32,
-						struct bpf_ct_opts___new *, u32),
-		    void *ctx)
-{
-	struct bpf_ct_opts___new opts_def = { .l4proto = IPPROTO_TCP, .netns_id = -1 };
-	struct bpf_sock_tuple bpf_tuple;
-	struct nf_conn *ct;
-
-	__builtin_memset(&bpf_tuple, 0, sizeof(bpf_tuple.ipv4));
-
-	opts_def.reserved[0] = 1;
-	ct = lookup_fn(ctx, &bpf_tuple, sizeof(bpf_tuple.ipv4), &opts_def,
-		       sizeof(opts_def));
-	opts_def.reserved[0] = 0;
-	if (ct)
-		bpf_ct_release(ct);
-	else
-		test_einval_reserved_new = opts_def.error;
-
-	bpf_tuple.ipv4.saddr = bpf_get_prandom_u32(); /* src IP */
-	bpf_tuple.ipv4.daddr = bpf_get_prandom_u32(); /* dst IP */
-	bpf_tuple.ipv4.sport = bpf_get_prandom_u32(); /* src port */
-	bpf_tuple.ipv4.dport = bpf_get_prandom_u32(); /* dst port */
-
-	/* use non-default ct zone */
-	opts_def.ct_zone_id = 10;
-	opts_def.ct_zone_dir = NF_CT_ZONE_DIR_ORIG;
-	ct = alloc_fn(ctx, &bpf_tuple, sizeof(bpf_tuple.ipv4), &opts_def,
-		      sizeof(opts_def));
-	if (ct) {
-		__u16 sport = bpf_get_prandom_u32() % 65535 + 1;
-		__u16 dport = bpf_get_prandom_u32() % 65535 + 1;
-		union nf_inet_addr saddr = {};
-		union nf_inet_addr daddr = {};
-		struct nf_conn *ct_ins;
-
-		bpf_ct_set_timeout(ct, 10000);
-
-		/* snat */
-		saddr.ip = bpf_get_prandom_u32();
-		bpf_ct_set_nat_info(ct, &saddr, sport, NF_NAT_MANIP_SRC___local);
-		/* dnat */
-		daddr.ip = bpf_get_prandom_u32();
-		bpf_ct_set_nat_info(ct, &daddr, dport, NF_NAT_MANIP_DST___local);
-
-		ct_ins = bpf_ct_insert_entry(ct);
-		if (ct_ins) {
-			struct nf_conn *ct_lk;
-
-			/* entry should exist in same ct zone we inserted it */
-			ct_lk = lookup_fn(ctx, &bpf_tuple, sizeof(bpf_tuple.ipv4),
-					  &opts_def, sizeof(opts_def));
-			if (ct_lk) {
-				bpf_ct_release(ct_lk);
-				test_ct_zone_id_succ_lookup = 0;
-			}
-
-			/* entry should not exist with wrong direction */
-			opts_def.ct_zone_dir = NF_CT_ZONE_DIR_REPL;
-			ct_lk = lookup_fn(ctx, &bpf_tuple, sizeof(bpf_tuple.ipv4),
-					  &opts_def, sizeof(opts_def));
-			opts_def.ct_zone_dir = NF_CT_ZONE_DIR_ORIG;
-			if (ct_lk)
-				bpf_ct_release(ct_lk);
-			else
-				test_ct_zone_dir_enoent_lookup = opts_def.error;
-
-			/* entry should not exist in default ct zone */
-			opts_def.ct_zone_id = 0;
-			ct_lk = lookup_fn(ctx, &bpf_tuple, sizeof(bpf_tuple.ipv4),
-					  &opts_def, sizeof(opts_def));
-			if (ct_lk)
-				bpf_ct_release(ct_lk);
-			else
-				test_ct_zone_id_enoent_lookup = opts_def.error;
-
-			bpf_ct_release(ct_ins);
-			test_ct_zone_id_insert_entry = 0;
-		}
-		test_ct_zone_id_alloc_entry = 0;
-	}
-}
-
 SEC("xdp")
 int nf_xdp_ct_test(struct xdp_md *ctx)
 {
 	nf_ct_test((void *)bpf_xdp_ct_lookup, (void *)bpf_xdp_ct_alloc, ctx);
-	nf_ct_opts_new_test((void *)bpf_xdp_ct_lookup, (void *)bpf_xdp_ct_alloc, ctx);
 	return 0;
 }
 
@@ -338,7 +231,6 @@ SEC("tc")
 int nf_skb_ct_test(struct __sk_buff *ctx)
 {
 	nf_ct_test((void *)bpf_skb_ct_lookup, (void *)bpf_skb_ct_alloc, ctx);
-	nf_ct_opts_new_test((void *)bpf_skb_ct_lookup, (void *)bpf_skb_ct_alloc, ctx);
 	return 0;
 }
 
-- 
2.53.0




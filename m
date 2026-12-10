Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917850;
	b=T6UN8XAGmjRD21fFbNy9h18iz2ZiZWwiymHCaNjc9K7zDkIwhacd4r+f3b8BW/lptDkN
	 IfREWSi5MRR+V7cLXu0xoASiAfCLpKrNFFIGiDk5swa5z8VaUT16/LFKWKrbmCgmkydEM
	 ZFlIRfinAIeSc4OK5lGCtyKGnBLJkNtXMTT3GZ/22wNq5GrKPgmRY+gWiDpBSNPgKLDwe
	 SiXT4IGS20ZDQyoObDUrQ0/A/Xpj+IHmCxCAIfDFLoGbLc2tCJwW4u2S7GnEePD7bGgUU
	 Ntp8dwqIKYxCSUcinBxhyKHMHNyk3N00xkHrbMMRb69xnJVOAJUz+xNerrOm5gq3r4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917850;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=105HsxHLxNjaar6HS1wf7vWofT0qICTkNgITLJMNFX4=;
	b=RgV3FPvgpAETNyEZN7htPRy89PDV9qalE4p6u1yBprprw0HSmqWDj5ZHpNu8e4IIlz+U
	 o0eGnikkoDWOUntfv7jO+X32agPmjdxoCpyi4D9iwCREcZZn08sGDW6QEUBkds4rVlOK5
	 hMrRLbzofj14cSOzrpU8ykNEppQXn93qxu7Ophfyt6dZgltxDQ6zN/5CIRfeLdnvKCZEv
	 nFTeR2PU9YsWMQmSv/gyCQfgJixdc755J5eZeLKpp3NbARqar5+zOtcvu09JN6/b3L0B7
	 xxNBCFBZ0/1vQwnZN/fXIFBLL7xvU6x4/46SSTfdtuuTdLuk/k2THKtXvQ0kQRM+P4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UZxG1o1R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4145F606A31A;
	Thu, 10 Dec 2026 15:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UZxG1o1R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 960B51F00936;
	Thu, 10 Dec 2026 15:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917850;
	bh=105HsxHLxNjaar6HS1wf7vWofT0qICTkNgITLJMNFX4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UZxG1o1Re1LFWa5s7gUP3aA7jHI3c+dp304bwQAcIto4nqJzy8aWBRSjjCRACZ4MD
	 fyIfOfKQIc02YBXlKv22rotoSg1sjrpcbKHQAFRMW9m+Lcrvvmo53026Igc7ADu0DV
	 WBHXgR8Qzm1qwXnR4iL8Vs5KYYiqQ3bq4Giow7TY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shung-Hsi Yu <shung-hsi.yu@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 376/443] Revert "selftests/bpf: Update tests for new ct zone opts for nf_conntrack kfuncs"
Date: Thu, 10 Dec 2026 14:39:39 +0100
Message-ID: <20261210134030.085046224@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Shung-Hsi Yu <shung-hsi.yu@suse.com>

Since 6.1.192, bpf_nf/xdp-ct and bpf_nf/tc-bpf-ct fail because
test_bpf_nf.bpf.o can no longer be loaded:

  failed to resolve CO-RE relocation <byte_off> [138] struct bpf_ct_opts___new.ct_zone_id (0:4 @ offset 10)
  libbpf: prog 'nf_xdp_ct_test': failed to load: -22

Upstream commit a87f34e742d2 ("selftests/bpf: Update tests for new ct
zone opts for nf_conntrack kfuncs") was backported to both branches as a
Stable-dep-of 5e8c349bc8d7 ("selftests/bpf: Fix flaky bpf_nf test when
random NAT port is 0"), but the kernel feature it exercises,
ece4b2969041 ("net: netfilter: Make ct zone opts configurable for bpf ct
helpers"), only exists since v6.10.

Reverts 6.1.y commit 2af4d8146c6702f579178094ba44e160790438d7 to fix the
failure.

Signed-off-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/testing/selftests/bpf/config            |   1 -
 .../testing/selftests/bpf/prog_tests/bpf_nf.c |   7 --
 .../testing/selftests/bpf/progs/test_bpf_nf.c | 108 ------------------
 3 files changed, 116 deletions(-)

diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index 93cd02c417fc2..59cec4244b3a7 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -62,7 +62,6 @@ CONFIG_NETFILTER_XT_MATCH_STATE=y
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
index 2dc3ee964ee87..917234b35c685 100644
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
 
@@ -241,97 +221,10 @@ nf_ct_test(struct nf_conn *(*lookup_fn)(void *, struct bpf_sock_tuple *, u32,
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
 
@@ -339,7 +232,6 @@ SEC("tc")
 int nf_skb_ct_test(struct __sk_buff *ctx)
 {
 	nf_ct_test((void *)bpf_skb_ct_lookup, (void *)bpf_skb_ct_alloc, ctx);
-	nf_ct_opts_new_test((void *)bpf_skb_ct_lookup, (void *)bpf_skb_ct_alloc, ctx);
 	return 0;
 }
 
-- 
2.53.0




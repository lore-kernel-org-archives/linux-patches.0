Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384000;
	b=LXx6C+g6QAfDk8DLhvoPTs4ZB6z9ADwmMNOg/PyxzU34kxng7w52vcKDN3UMaDkaNyMo
	 EUFe1pYOcgBUGmkDWnmS7Y+TXmtllYsVUP1xAvJZAX9KVdJrsXKNTXJt/g9JpM3Tin80L
	 bHbIqJkVQpD4iuR5JIsBUBdbSBJAncJlPxCWy4ZGzbF0g8uFITPkULkd0dHqjRk9tTeBa
	 DfjslcScOUie7tdUjSOoWFPr4yW27K0Il1QdK/9HkRBrByTDDRljo3/DIy75ydN/xgsCl
	 zak8T8i1bLWlNoS8X3vbAALZQuHgsRr2zkxGITB9xzPNh5niv3iBKrdtu7jAj3qjSTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384000;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gbgv+L2VlitKvqC6SikELuVM/UDZ2o70AYfs0Ul17x4=;
	b=en0euCTZDSJ0EVqG7Mj1iNrR4OYBOAWsmhCK48itwJY6wpBE8xtntmjETJgzzk7bahtT
	 BK3AwTJn3EW/hHolDiJN8RDPMBETjj9LYZYRPNM6N3a49zjG4ZjfA1fhwLp3ZBsm60U41
	 fYn1EtwSD47qPNfqGg5arOgLZqVEACFOubst8Afi4FXWOXH6l76YQGkQpMkspFcDH7igc
	 rz6QYnl8wijBEt/7Md9J2GKutXkwTNx2tWuFbU6mdpJxgWTgk1nzsuXC5Q24/owxtFiIx
	 3BqPdtw+m3/6HXys/yTgYGNQRn+ZveiO1DLcZYP8kM/nwp38OO8s4ckvc0uv/zsAcdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="pvPlep/G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BB2606A32C;
	Fri,  4 Dec 2026 11:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pvPlep/G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CF971F000C2;
	Fri,  4 Dec 2026 11:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384000;
	bh=gbgv+L2VlitKvqC6SikELuVM/UDZ2o70AYfs0Ul17x4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pvPlep/GsWMkxzjgUrPjiF9zHuK72xSXVnw+YxM+mVE9i7DkQ4erJlPRaUAdjJgI1
	 5Qf+SMBgit/xy6h378ZYp716P0sYqdHK+5FHLuv8dy5jdgSJKycQ5fRG48eGYDsy7t
	 ksvgwpzF9U5y4Sgyxq995tmBvlGQlgalLX/bL8qw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack3000@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
Subject: [PATCH 6.12 452/555] selftests/landlock: Test that layering does not break refer
Date: Fri,  4 Dec 2026 19:08:15 +0900
Message-ID: <20261204100626.653801065@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Günther Noack <gnoack3000@gmail.com>

commit 047e27306d268d6972f8242b69f50e5814b09282 upstream.

Regression test to exercise that layered Landlock domains do not
accidentally deny the LANDLOCK_ACCESS_FS_REFER access right.  This
used to be the case when layering a non-filesystem ruleset with a
filesystem-enforcing ruleset.  In that case, REFER operations that
would have been allowed for the individual rulesets would get denied
when layering the same rulesets.

Link: https://github.com/landlock-lsm/linux/issues/67
Link: https://github.com/landlock-lsm/go-landlock/issues/66
Fixes: fff69fb03dde ("landlock: Support network rules with TCP bind and connect")
Cc: stable@vger.kernel.org
Signed-off-by: Günther Noack <gnoack3000@gmail.com>
Link: https://patch.msgid.link/20261113-b4-landlock-refer-nonfs-layer-v3-3-02d7e42bcdfd@gmail.com
Signed-off-by: Mickaël Salaün <mic@digikod.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 tools/testing/selftests/landlock/fs_test.c |   54 +++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -2612,6 +2612,60 @@ TEST_F_FORK(layout1, refer_denied_by_def
 }
 
 /*
+ * Regression test for layered domains: The two enforced Landlock layers both do
+ * not restrict the tested "refer" operations on their own, so they should also
+ * not restrict them when they are layered, regardless of the layer order.
+ */
+static void test_layering_does_not_break_refer(
+	struct __test_metadata *const _metadata,
+	const struct landlock_ruleset_attr *const non_fs_attr,
+	const bool non_fs_first)
+{
+	ASSERT_EQ(0, unlink(file1_s1d2));
+
+	if (non_fs_first)
+		drop_access_rights(_metadata, non_fs_attr);
+
+	enforce_fs(_metadata, LANDLOCK_ACCESS_FS_REFER, layer_dir_s1d1_refer);
+
+	if (!non_fs_first)
+		drop_access_rights(_metadata, non_fs_attr);
+
+	EXPECT_EQ(0, test_rename(file1_s1d1, file1_s1d2));
+	EXPECT_EQ(0, test_rename(file1_s1d2, file1_s1d1));
+	EXPECT_EQ(0, test_exchange(file2_s1d1, file2_s1d2));
+	EXPECT_EQ(0, test_exchange(file2_s1d2, file2_s1d1));
+}
+
+static const struct landlock_ruleset_attr net_attr = {
+	.handled_access_net = LANDLOCK_ACCESS_NET_BIND_TCP,
+};
+
+static const struct landlock_ruleset_attr scoped_attr = {
+	.scoped = LANDLOCK_SCOPE_SIGNAL,
+};
+
+TEST_F_FORK(layout1, layering_fs_then_net_does_not_break_refer)
+{
+	test_layering_does_not_break_refer(_metadata, &net_attr, false);
+}
+
+TEST_F_FORK(layout1, layering_net_then_fs_does_not_break_refer)
+{
+	test_layering_does_not_break_refer(_metadata, &net_attr, true);
+}
+
+TEST_F_FORK(layout1, layering_fs_then_scoped_does_not_break_refer)
+{
+	test_layering_does_not_break_refer(_metadata, &scoped_attr, false);
+}
+
+TEST_F_FORK(layout1, layering_scoped_then_fs_does_not_break_refer)
+{
+	test_layering_does_not_break_refer(_metadata, &scoped_attr, true);
+}
+
+/*
  * Tests walking through a denied root mount.
  */
 TEST_F_FORK(layout1, refer_mount_root_deny)



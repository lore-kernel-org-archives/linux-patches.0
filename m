Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384776;
	b=ZRC5IKONkMAmPn3GGQv4hoa3AD7htvQLqM/4SLhVqm7G9c07u6fWNDcSxadZ0JbYjCOi
	 9JAeWjtfsDOQCl1cg18AgH5ZgrUMgRc5XFu7yxGBWFQ3fyqheYbNFAOfch6xm+K3LNfS9
	 oDx/dydcFFU5J3rF7GtmDH3Qr9FennqzuZO7HloDDSNrOxhx+0JiSY5J/mm0qDCGF3DTj
	 5ImQJ+DdYjc7P08sHyFuDLYnMlIoQPnix7wogdgQWcGxrPonpS43a5JNpjc4ZIeJ9h+ZI
	 7D9/XMjub2oAkZq6chZIHRH1QRtgJHooDPK8EVPjy/b32rM6jO9bJwGYG+GOOyfWr1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384776;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zse8UCrKgzZZW8lWKuOa8D8GkA7mPqxgPBR3Fi549q4=;
	b=36odqdrc3myZ+yzp1LO/WKP/tk7yc9yTzGJLWM5HPR2EjsB20coN0Tsy/meZy4Hi3hJN
	 l/ibghcWZaE9LgKmHwg1vIwTlcZ9mmmeCljO/a14gFO+ohcERwDnDxWPbn0X0QKbbiSBK
	 Dgy1LQc5mVrx/4xbbJonLz1zv7zpbMVwDgdp1BFv/NLkFgYyl3dtCx/4rkPb56881MSoo
	 oi2udU0po9aE8xNC2ujLgmW+Gpz6CaPHZrxp/ffbEvkUrEUsG2KK3X1DBzKX3DdkFU7vY
	 b1yABWtBtYsYTn3Lt6WHXv93qUWkluYIuwK5O0Aw5xdnAaGZb3/9VrpmsoCUtAgqrqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IM8flmqo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9C0606A32F;
	Fri,  4 Dec 2026 11:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IM8flmqo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 041571F000C2;
	Fri,  4 Dec 2026 11:46:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384776;
	bh=Zse8UCrKgzZZW8lWKuOa8D8GkA7mPqxgPBR3Fi549q4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IM8flmqojneI1IB9qA2yS+uzw3vUZEkdR7TqNHv/7QMp8UYl5hbuQ+tYjYDH9cH/B
	 6khERa48jih+NxZYxJKD5G66AKXDXaTaEQjSL+Y9c/Kb2Xj50sOfe44w7aAMz2Ybnp
	 GkZ9V4CzpNk3D/cpfhKmMHzlLCRmTtMV4nxa2x7s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Georgia Garcia <georgia.garcia@canonical.com>,
	John Johansen <john.johansen@canonical.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0290/1167] apparmor: fix profile leak when a policy load fails
Date: Fri,  4 Dec 2026 18:55:17 +0900
Message-ID: <20261204100709.593265212@linuxfoundation.org>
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

From: Georgia Garcia <georgia.garcia@canonical.com>

[ Upstream commit ce94927fa4173fcc1eca27bdc65a140064c8f1e6 ]

The error paths of aa_replace_profiles() and aa_unpack() do not break
the refcount cycle between label and proxy. They just aa_put_profile()
the new profiles, which drops the label refcount from 2 to 1, and the
proxy keeps the profile alive. Every failed atomic policy load
(e.g. "profile can not be replaced", or a later profile in the blob
failing to unpack) leaks every new profile in the set, along with its
proxy, rules and its loaddata reference.

The leak is usually not visible from userspace, because the raw_data
directory for a failed load is not created, but it becomes visible
when the blob is deduplicated onto an existing loaddata, which then
keeps its policy/raw_data/<rev> directory forever.

Add aa_put_unpublished_profile(), which drops the profile's own proxy
before putting the profile, and use it on those error paths. The
proxy of an unpacked profile is always freshly allocated and not
referenced by anything else before the profile is published, so
putting it is safe.

Fixes: 637f688dc3dc ("apparmor: switch from profiles to using labels on contexts")
Cc: stable@vger.kernel.org
Signed-off-by: Georgia Garcia <georgia.garcia@canonical.com>
Signed-off-by: John Johansen <john.johansen@canonical.com>
[ sashal: Context lines adjusted for the older base: AUDIT_MODE() takes a non-const profile pointer and aa_unpack() lacks the compressed_data cleanup lines; the functional hunks are unchanged. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 security/apparmor/include/policy.h | 20 ++++++++++++++++++++
 security/apparmor/policy.c         |  3 +++
 security/apparmor/policy_unpack.c  |  4 +++-
 3 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/security/apparmor/include/policy.h b/security/apparmor/include/policy.h
index 17d5492fdc832..70581be3138fc 100644
--- a/security/apparmor/include/policy.h
+++ b/security/apparmor/include/policy.h
@@ -391,6 +391,26 @@ static inline void aa_put_profile(struct aa_profile *p)
 		kref_put(&p->label.count.count, aa_label_kref);
 }
 
+/**
+ * aa_put_unpublished_profile - put a profile that was never made visible
+ * @p: profile  (MAYBE NULL)
+ *
+ * A newly allocated profile and its proxy reference each other
+ * (proxy->label holds a label refcount). That cycle is normally broken
+ * when the profile is replaced or removed, which redirects the proxy.
+ * A profile that is discarded before being added to the policy tree
+ * never goes through either path, so break the cycle here, otherwise
+ * the profile, its proxy and its rawdata are leaked.
+ */
+static inline void aa_put_unpublished_profile(struct aa_profile *p)
+{
+	if (p && p->label.proxy) {
+		aa_put_proxy(p->label.proxy);
+		p->label.proxy = NULL;
+	}
+	aa_put_profile(p);
+}
+
 static inline int AUDIT_MODE(struct aa_profile *profile)
 {
 	if (aa_g_audit != AUDIT_NORMAL)
diff --git a/security/apparmor/policy.c b/security/apparmor/policy.c
index eeece851c2c57..c04a77fc103f8 100644
--- a/security/apparmor/policy.c
+++ b/security/apparmor/policy.c
@@ -1387,6 +1387,9 @@ ssize_t aa_replace_profiles(struct aa_ns *policy_ns, struct aa_label *label,
 	}
 	list_for_each_entry_safe(ent, tmp, &lh, list) {
 		list_del_init(&ent->list);
+		/* new was never added to the policy tree */
+		aa_put_unpublished_profile(ent->new);
+		ent->new = NULL;
 		aa_load_ent_free(ent);
 	}
 
diff --git a/security/apparmor/policy_unpack.c b/security/apparmor/policy_unpack.c
index 2514672214dd9..8557dc014dbf9 100644
--- a/security/apparmor/policy_unpack.c
+++ b/security/apparmor/policy_unpack.c
@@ -1504,11 +1504,13 @@ int aa_unpack(struct aa_loaddata *udata, struct list_head *lh,
 
 fail_profile:
 	kfree(ns_name);
-	aa_put_profile(profile);
+	aa_put_unpublished_profile(profile);
 
 fail:
 	list_for_each_entry_safe(ent, tmp, lh, list) {
 		list_del_init(&ent->list);
+		aa_put_unpublished_profile(ent->new);
+		ent->new = NULL;
 		aa_load_ent_free(ent);
 	}
 
-- 
2.53.0




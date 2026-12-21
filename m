Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870117;
	b=pOMknLpvQOYleAPwKt+B3O+H2ZNZkrSoCwIylsQamI0twmGv9raXKrsey5+GOPiCKnu4
	 +b0xh0eWYgx6jKHZrNjR88jCa1V/n8XinDVamO5PqWjwugCEWUcSkYryn9vzUGUioUhpl
	 kd2v0WIl9uc1zAeqn2qbrcUazTg3FCgfCbqzAyL5Ed5MHwysag6A0KbWv36H/9WwTsras
	 E1XBmIgMtbN0FLiGsQ6V/qiCBWgIOzU0fq6Xd3rcavBAyBsJg0zgdx/T+uFoZBaRrQWXR
	 1OJ76GHJ0RhSZYRFyCphTc5fA/brAA0CNQze9ffFMbtTumV4J98LTA8F+Vih7GNc4ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870117;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NfWctdxr9Hl7S/vPU4yoRJfrDhm4ZJHHDi1w8msAi1I=;
	b=QeZpjg9yZrNY9ZaynAYCMGjjAb2rQc/FNo121sH5CU8hvg7N/4xmALncX+PVtP8DWts1
	 E8WbLadGMOTMOjqMxNgGvQN8wubNU/eVkYl7Iv1/eubaswtfq3w+s4KFGHTcRmObawiRR
	 9vlQza1GMMKvCnWBuh4STOyz6L694dCfp83Qb1WFQHd08XueybU3jHJorHcdo0CP3Yw//
	 Nr4ioCCRfBGUJTpeRAHKyLaVAVCaya+/gjY0PGO8ptGJHyGkw+LjpP5pfoW7Un/Slp3pc
	 ph4zlTBam3eIJpZNrayhBdWqsJitorjSwpuEiVRTlJ8FJTCH/woRpFtZPILaYhl0MXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x30hctih;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1B5606A31A;
	Mon, 21 Dec 2026 16:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x30hctih
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1347B1F000D9;
	Mon, 21 Dec 2026 16:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870117;
	bh=NfWctdxr9Hl7S/vPU4yoRJfrDhm4ZJHHDi1w8msAi1I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x30hctihsz3HLmMKZoAs+uub0rB7RCERNdSm6gfMYwrnABW7FRLsN43rg0TKcNnyY
	 g2nWjJ+PzNH8vX4V/IZHOo0jzTweIx4EUNNuFwM7nmZbDZuAtjHJFZR1BJTft82TIR
	 lOhrh3eTCYZXfVs6Z4laiBrcoUsKleOjxfILqVDc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	Amir Goldstein <amir73il@gmail.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 307/336] ovl: compare lower idmaps by their mappings
Date: Mon, 21 Dec 2026 16:54:08 +0100
Message-ID: <20261221155110.513954037@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Amir Goldstein <amir73il@gmail.com>

[ Upstream commit 2eaf29389c66ce87d08ddd3e23357e0809235a4f ]

With index=on or nfs_export=on, overlayfs fails the mount if two lower
layers on the same filesystem have different idmaps.  It compares the
idmap objects, but every mount_setattr(MOUNT_ATTR_IDMAP) call allocates
a new idmap object, even for the same user namespace.  Container
runtimes, such as podman with --userns=auto, idmap each lower layer
with its own mount_setattr() call, using the same user namespace, so
their mount now fails, although all the layers map the same ids.

Add mnt_idmap_equal(), which compares the uid and gid mappings of two
idmaps, and use it to compare the lower idmaps.

Fixes: 720f40c05b27 ("ovl: reject different lower idmaps on the same fs")
Closes: https://github.com/podman-container-tools/podman/issues/30442
Cc: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
Link: https://patch.msgid.link/20261208100808.1221072-2-amir73il@gmail.com
Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>
Reviewed-by: Giuseppe Scrivano <giuseppe@scrivano.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[ sashal: Adjusted context to match existing non-const mnt_idmap function signatures. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/mnt_idmapping.c            |   37 +++++++++++++++++++++++++++++++++++++
 fs/overlayfs/super.c          |    2 +-
 include/linux/mnt_idmapping.h |    1 +
 3 files changed, 39 insertions(+), 1 deletion(-)

--- a/fs/mnt_idmapping.c
+++ b/fs/mnt_idmapping.c
@@ -336,6 +336,43 @@ void mnt_idmap_put(struct mnt_idmap *idm
 }
 EXPORT_SYMBOL_GPL(mnt_idmap_put);
 
+static bool uid_gid_map_equal(const struct uid_gid_map *a,
+			      const struct uid_gid_map *b)
+{
+	u32 nr_extents = a->nr_extents;
+
+	if (nr_extents != b->nr_extents)
+		return false;
+	if (nr_extents <= UID_GID_MAP_MAX_BASE_EXTENTS)
+		return !memcmp(a->extent, b->extent,
+			       nr_extents * sizeof(a->extent[0]));
+	return !memcmp(a->forward, b->forward,
+		       nr_extents * sizeof(a->forward[0]));
+}
+
+/**
+ * mnt_idmap_equal - check whether two idmappings map the same ids
+ * @a: the first idmapping
+ * @b: the second idmapping
+ *
+ * Each idmapped mount created by mount_setattr() gets its own copy of the
+ * idmapping, so two mounts idmapped with the same user namespace have
+ * different idmapping objects.  Compare the mappings themselves.
+ *
+ * Return: true if @a and @b map the same ids, false otherwise.
+ */
+bool mnt_idmap_equal(const struct mnt_idmap *a, const struct mnt_idmap *b)
+{
+	if (a == b)
+		return true;
+	/* The nop and invalid idmappings have empty maps */
+	if (!is_valid_mnt_idmap(a) || !is_valid_mnt_idmap(b))
+		return false;
+	return uid_gid_map_equal(&a->uid_map, &b->uid_map) &&
+	       uid_gid_map_equal(&a->gid_map, &b->gid_map);
+}
+EXPORT_SYMBOL_GPL(mnt_idmap_equal);
+
 int statmount_mnt_idmap(struct mnt_idmap *idmap, struct seq_file *seq, bool uid_map)
 {
 	struct uid_gid_map *map, *map_up;
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -1144,7 +1144,7 @@ static int ovl_get_layers(struct super_b
 
 			if (!fs->lower_idmap) {
 				fs->lower_idmap = idmap;
-			} else if (fs->lower_idmap != idmap) {
+			} else if (!mnt_idmap_equal(fs->lower_idmap, idmap)) {
 				pr_err("lower layer '%pd2' conflicts with idmap of another lower layer on the same fs, mount with '-o index=off,nfs_export=off' to override.\n",
 				       l->path.dentry);
 				iput(trap);
--- a/include/linux/mnt_idmapping.h
+++ b/include/linux/mnt_idmapping.h
@@ -123,6 +123,7 @@ int vfsgid_in_group_p(vfsgid_t vfsgid);
 
 struct mnt_idmap *mnt_idmap_get(struct mnt_idmap *idmap);
 void mnt_idmap_put(struct mnt_idmap *idmap);
+bool mnt_idmap_equal(const struct mnt_idmap *a, const struct mnt_idmap *b);
 
 vfsuid_t make_vfsuid(struct mnt_idmap *idmap,
 		     struct user_namespace *fs_userns, kuid_t kuid);



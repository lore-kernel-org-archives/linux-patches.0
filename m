Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433975;
	b=YV/YaJ/AB00eXTgrniWdMWM1w2HgKdbPibMc/DsFEhKrxwRnJUvldjJIGnKUeQRQZntu
	 wTV/1ZMmHVAC1twFKOIHIUvxjTQDDWbn5Yoqw/4HkypsVCwZ2yK6cVvh1A040thxvDWbp
	 64mkrM75sGlp8hvFdbXaB8QzIDkdYN7al8J4rM6CHZesKqiy7MngM7q4Iw+LtLdffqz5s
	 Kv8wbGdhH2PKRSOLeApn1L3FALrgb2ZMbvjBUD2cqZL3HDjG8EXvswUsAown720Q3TWnl
	 S4TlWiQOWdamC4nCji5QWSqM8znlKEyrmsz2IJ3SeERw2bs02ta6fuucyd3Q1XNiq4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z6cvg5qCzGzgxc3i3sIPbf/MrbEh+RWpwiQRYAa9LsQ=;
	b=eZAqG9RCbZ5U1DmAacA2kPwZ1LfznYZ/Hvt1+5dDBYZ0RrzGCOrp/ya7HiX8LGL9GS3L
	 +xJ6Po9Mojupv8upMVIT64YC4Thfha5tPzdehD7d4/19EfbVsgzAUsPh+31RhKASDTo2/
	 EesrpqYfA+H5z+BfL0FInlVq3o7DDVMmZOXUHzdMsl3nqUnGO3p+fw+oFFTKRGiWoWX3k
	 xkFFB9hNXK7VM7yB8W8vOiwFbFmAGoqhtcElZPfsQxY8E2kExOLQX1IPahgDTl4ta3P7n
	 kcX3Oehgcu/3BsfpvrL4xjcwMG7j+up/NmYWG7vAG0dWDCr55C6jtpf4d7OVEXHOx/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GAVmzwzQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E48D606A31D;
	Wed, 16 Dec 2026 15:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GAVmzwzQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00FF1F00936;
	Wed, 16 Dec 2026 15:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433975;
	bh=Z6cvg5qCzGzgxc3i3sIPbf/MrbEh+RWpwiQRYAa9LsQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GAVmzwzQvJO1kdB6SMc5Ybpk8IEyINW30y/+F95GT91WKmpbTfxZjZhfPDUrEWysf
	 IZbGwxufkIIZlfXP4BXzGE7sQmdanMROeOgLmBhVpnoIafqTtl9nmtd+/7Tvb+Ep41
	 KskQeLXefyArYUJIWHqJF0u593eyXuBpOQRMppXA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hengyu Liang <hengyul@cs.unc.edu>,
	Jan Kara <jack@suse.cz>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 7.3 0395/1124] ext4: do not accept rec_len 0 for block sizes below 64k
Date: Wed, 16 Dec 2026 15:42:16 +0100
Message-ID: <20261216145352.293667300@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Hengyu Liang <hengyul@cs.unc.edu>

commit 474b6405c0f6a29ab3ae749647c2bc06970bff53 upstream.

Commit afa6d5a16bf2 ("ext4: remove PAGE_SIZE checks for rec_len
conversion") made ext4_rec_len_from_disk() read a rec_len of 0 as "this
entry covers the whole block" for every block size.

However, this special value only exists for block sizes of 64k and
more. With smaller blocks, a rec_len of 0 means that the directory
block is corrupted. As of now, a directory block that has been
overwritten with zeroes is treated as an empty block. The kernel no
longer reports the corruption and can store new entries in that block,
while e2fsck still reports the block as corrupted.

The issue can be reproduced on a file system without metadata_csum:

    mke2fs -q -t ext4 -b 1024 -O ^metadata_csum,^dir_index img 8M
    mount -o loop img /mnt
    mkdir /mnt/d
    for i in $(seq 100); do touch /mnt/d/file_with_a_long_name_$i; done
    umount /mnt
    dd if=/dev/zero of=img bs=1024 count=1 conv=notrunc \
        seek=$(debugfs -R "bmap d 1" img)
    mount -o loop img /mnt
    touch /mnt/d/new

Before commit afa6d5a16bf2 ("ext4: remove PAGE_SIZE checks for rec_len
conversion"), the last command fails with "Structure needs cleaning".
After that commit, it succeeds.

This patch makes ext4_rec_len_from_disk() return the on-disk value
unchanged when the block size is below 64k, as e2fsprogs does.

Fixes: afa6d5a16bf2 ("ext4: remove PAGE_SIZE checks for rec_len conversion")
Cc: stable@vger.kernel.org
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Baokun Li <libaokun@linux.alibaba.com>
Link: https://patch.msgid.link/20261006111546.3252481-1-hengyul@cs.unc.edu
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/ext4.h |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -2613,6 +2613,13 @@ ext4_rec_len_from_disk(__le16 dlen, unsi
 {
 	unsigned len = le16_to_cpu(dlen);
 
+	/*
+	 * Only blocks of 64k and more need the special encoding of rec_len.
+	 * For smaller blocks 0 and EXT4_MAX_REC_LEN are not valid lengths
+	 * and must not be taken for an entry that spans the whole block.
+	 */
+	if (blocksize < 65536)
+		return len;
 	if (len == EXT4_MAX_REC_LEN || len == 0)
 		return blocksize;
 	return (len & 65532) | ((len & 3) << 16);



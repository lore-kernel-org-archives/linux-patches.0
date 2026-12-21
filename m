Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869104;
	b=itTEVQ0qnRslKA5mgKxaisFThsCtzct14o8z2IOOLG+x9KLjXPUalOQiH5BILhwrI6WC
	 vHrXFMOVv4QZ67pxVUc+mvhFHXGjW6tTpeL+WlL+ksGuaCSoP/NkmzEH2mdC+JtxOBJ6x
	 gNqp6N25EYDr9DbAVRhclxbOCI1opJLe8nFD2Mn+f1y1mpBJ5Oxcq8eiUWiQtUJ6ubFdu
	 UlV+/FDRFQpel2DqGy9StsRt1Dx0mw2wQPrZmKL8wii8bejcV4MdxE0RL+pTr5ta8Go9C
	 PSmtS0Bm3XwgnWPyuJEbqiQzW6rgrJJTqXSyJttIjmtdRgHWwDAIPd0tQUdEhqRbG4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869104;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BGlqbZv+Ric9dTAMPDAVhD/zcYoHuGVDxZBFcPZf3Yk=;
	b=Gz/q9A4xxjmhXVnBVCJlmqYcqRKdkJuM92DNQOhN2z2yQ+aI6mMDvc32AZ/s2r0CvSu/
	 dLahBacojnPY4WuQ6bfuBfWSu7F0P84fceeWcOjW+pBa3YSDYICkgV7VQrDz1WtTd259L
	 yimXoHCXYFcoZVxqtTmJ3NYBre2kgrq6w026nACXv+qQRajaxioj7Ye9YAHCYegIePjeG
	 R9rPzvBf5n9181cTGp4wTcW9Nw/suk61qI0Y0fxWnnJkZJr2fgBiiC6IXRKTuqFwMUFDC
	 0V0ccD4ZM6uZDkjjefG2rC6i83eoveoueCMoG2XkvpbPpvQQRqXXOwYZiRwndO+QEOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DgDWkitq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3232C606A339;
	Mon, 21 Dec 2026 16:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DgDWkitq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B6C61F000D9;
	Mon, 21 Dec 2026 16:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869103;
	bh=BGlqbZv+Ric9dTAMPDAVhD/zcYoHuGVDxZBFcPZf3Yk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DgDWkitqOvS7Md8bLyoW7xgD+llMncdcjY2S9aGhZ7mkE0DmAVZRpIUZj4EgmEBM2
	 e/3rkMWQMswrE/1mFKUnfglPrp0T4VuKkycDDtTJqntndZMntw1dyvZL/CATCZbaeK
	 hQjXTGgvrftMp+dyZjenZKbR0UnPNVtPz3qA5M6M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shradha Gupta <shradhagupta@microsoft.com>,
	Naman Jain <namjain@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 261/359] tools: hv: Zero unused bytes in KVP pool records
Date: Mon, 21 Dec 2026 16:52:41 +0100
Message-ID: <20261221155112.112429141@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Shradha Gupta <shradhagupta@microsoft.com>

[ Upstream commit 897c1d85422e9c96f3d8ac8ebe11426101911eb5 ]

KVP pool files store fixed-size key and value arrays. New records copy only
the supplied key and value lengths into uninitialized storage, but the
daemon writes each record in full. This can persist uninitialized heap
bytes in the unused array tails. Shorter value replacements and
string-based deletion compaction can also leave stale data in those tails.

Zero new records before populating them, clear values before replacement,
and copy complete records when compacting a pool after deletion.

Also clear unused tails when loading existing records so GET and
enumeration do not return legacy residual bytes. These sanitized records
reach disk on the next successful update to that pool; loading alone does
not rewrite the file.

The record layout and logical key/value strings are unchanged.

Fixes: db425334e5bb ("Tools: hv: Fully support the new KVP verbs in the user level daemon")
Signed-off-by: Shradha Gupta <shradhagupta@microsoft.com>
Reviewed-by: Naman Jain <namjain@linux.microsoft.com>
Signed-off-by: Hamza Mahfooz <hamza@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/hv/hv_kvp_daemon.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/tools/hv/hv_kvp_daemon.c b/tools/hv/hv_kvp_daemon.c
index 1f64c680be13e..d57729f60de3f 100644
--- a/tools/hv/hv_kvp_daemon.c
+++ b/tools/hv/hv_kvp_daemon.c
@@ -203,6 +203,7 @@ static void kvp_update_mem_state(int pool)
 {
 	FILE *filep;
 	size_t records_read = 0;
+	size_t i, len;
 	struct kvp_record *record = kvp_file_info[pool].records;
 	struct kvp_record *readp;
 	int num_blocks = kvp_file_info[pool].num_blocks;
@@ -248,6 +249,15 @@ static void kvp_update_mem_state(int pool)
 		break;
 	}
 
+	/* Discard stale bytes after strings in existing pool records. */
+	for (i = 0; i < records_read; i++) {
+		len = strnlen(record[i].key, sizeof(record[i].key));
+		memset(record[i].key + len, 0, sizeof(record[i].key) - len);
+		len = strnlen(record[i].value, sizeof(record[i].value));
+		memset(record[i].value + len, 0,
+		       sizeof(record[i].value) - len);
+	}
+
 	kvp_file_info[pool].num_blocks = num_blocks;
 	kvp_file_info[pool].records = record;
 	kvp_file_info[pool].num_records = records_read;
@@ -327,8 +337,7 @@ static int kvp_key_delete(int pool, const __u8 *key, int key_size)
 		j = i;
 		k = j + 1;
 		for (; k < num_records; k++) {
-			strcpy(record[j].key, record[k].key);
-			strcpy(record[j].value, record[k].value);
+			memcpy(&record[j], &record[k], sizeof(record[j]));
 			j++;
 		}
 
@@ -383,6 +392,7 @@ static int kvp_key_add_or_modify(int pool, const __u8 *key, int key_size,
 		 * Found a match; just update the value -
 		 * this is the modify case.
 		 */
+		memset(record[i].value, 0, sizeof(record[i].value));
 		memcpy(record[i].value, value, value_size);
 		kvp_update_file(pool);
 		if (debug)
@@ -406,6 +416,7 @@ static int kvp_key_add_or_modify(int pool, const __u8 *key, int key_size,
 		kvp_file_info[pool].num_blocks++;
 
 	}
+	memset(&record[i], 0, sizeof(record[i]));
 	memcpy(record[i].value, value, value_size);
 	memcpy(record[i].key, key, key_size);
 	kvp_file_info[pool].records = record;
-- 
2.53.0




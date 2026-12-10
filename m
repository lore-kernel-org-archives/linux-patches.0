Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914568;
	b=BL3e52KzvxbyO+7/yPjQboxyXmOpquWL2PRzglJO6Fk7Llzdv8FNNo4kCYdbv7YomeDI
	 P1ymMKuXTzlL+SZ26M6dHJRWjknb86eUj8vDZ0/djeKLvUscIwyg9LzkOlwhoDJ2ucukA
	 E40k9sBF8yowTSK+Oa/r1SuL+u0z+XmAhXm/fVU+E3T8+Bw4/FIsnIBXNggoToQyp0ptD
	 /hEm+wt+Pf5TfGle3g9jen2TtFlmYeCXpY5UjRJGO3oq+VZAq1LICRMZWot6jp0Yp9/Rw
	 a5owprmwNCGee3211APm8zUUmVeV69htBjz1HbXzVF4a9b4VjnuGlEjnoOMUmn/hrcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914568;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fXv3eqQz4GdAqUiQiyMzAisBGVy1uI9RqJRsEIH6ezY=;
	b=PWP+f6u7aPbfORWrDTrkHK0RTgAK0CFgrC9zcfWqWn0EGXRVob3UFpXqpqQN0unlDfGl
	 1rIJEEkfQq1IN2t8wvC/5xRioY69LYQRjSwVyiZDM7DD+0EYDAbTXIjIv8gGsmSLGIgIF
	 +6lpkA0f6n4109qOz8yIDhz7G5cuJXmO+dXu1by3aUfxHRmEWnpUAS4sM4FlAX2grvaB5
	 TbHDopWRx+iyI2bY+dFcmUIPbYSwkq6nAnYcDEpevoe429FrDNzGVScvRKQAkD9u+MgWv
	 2Nj3aA1Ult7adgm9qZc7J5E3oTLCeAXcx+SlC8N1VWnsrN3tgpj+vGMGTGJYO08OQpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qomjLAMI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EA9606A31D;
	Thu, 10 Dec 2026 14:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qomjLAMI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7FDB1F0092B;
	Thu, 10 Dec 2026 14:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914568;
	bh=fXv3eqQz4GdAqUiQiyMzAisBGVy1uI9RqJRsEIH6ezY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qomjLAMIkl3GKr9nHVMsfs4zgVgFcLkLISuzRJfBwfmcnmCRvT8zXGq3M90pXvK2y
	 lHlCkkxQiskf21cmM43kMrlUNPjiIv3qzk6gnmMwBK6RgcwXME2Or1w11TnUmhZ+Ce
	 zKalZQhAK9gUYm/wVABtOg0FfMAe5OBAHR1rHuGs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 315/592] lib/buildid: Limit the number of ELF notes per parse
Date: Thu, 10 Dec 2026 14:36:26 +0100
Message-ID: <20261210134040.413238043@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 12af212c4ffacd548a78f9383977ce6ad1f7ac42 ]

parse_build_id() causes a hard lockup if an ELF file's PT_NOTE segments
are full of empty notes.

The note loop can walk all of p_filesz if those pages are in the page
cache, and bpf_get_stackid() on a BPF_F_STACK_BUILD_ID map can run it
in NMI context or with IRQs off. A note with zero n_namesz and n_descsz
advances the loop by just sizeof(Elf32_Nhdr), and all MAX_PHDR_CNT
program headers can be PT_NOTE and cover the same range of the file:

    U32_MAX / sizeof(Elf32_Nhdr) = U32_MAX / 12 ~ 358M notes per segment
    MAX_PHDR_CNT * 358M          = 256 * 358M   ~  92G notes per parse

The fix used here is to cap the number of notes walked per parse, as
MAX_PHDR_CNT does for program headers.

Fixes: cdbb44f9a74f ("lib/buildid: don't limit .note.gnu.build-id to the first page in ELF")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
Link: https://lore.kernel.org/bpf/20261203163126.48697-5-mason@kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 lib/buildid.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/lib/buildid.c b/lib/buildid.c
index c8b937da924a7..34c85ad1ba4b9 100644
--- a/lib/buildid.c
+++ b/lib/buildid.c
@@ -11,6 +11,7 @@
 #define BUILD_ID 3
 
 #define MAX_PHDR_CNT 256
+#define MAX_NOTE_CNT 1024
 
 struct freader {
 	void *buf;
@@ -192,7 +193,7 @@ static void freader_cleanup(struct freader *r)
  * identical.
  */
 static int parse_build_id(struct freader *r, unsigned char *build_id, __u32 *size,
-			  loff_t note_off, Elf32_Word note_size)
+			  loff_t note_off, Elf32_Word note_size, u32 *note_cnt)
 {
 	const char note_name[] = "GNU";
 	const size_t note_name_sz = sizeof(note_name);
@@ -204,6 +205,10 @@ static int parse_build_id(struct freader *r, unsigned char *build_id, __u32 *siz
 		return -EINVAL;
 
 	while (note_end - note_off > sizeof(Elf32_Nhdr) + note_name_sz) {
+		/* set upper bound on amount of notes we iterate, over all segments */
+		if (++*note_cnt > MAX_NOTE_CNT)
+			break;
+
 		nhdr = freader_fetch(r, note_off, sizeof(Elf32_Nhdr) + note_name_sz);
 		if (!nhdr)
 			return r->err;
@@ -246,7 +251,7 @@ static int get_build_id_32(struct freader *r, unsigned char *build_id, __u32 *si
 {
 	const Elf32_Ehdr *ehdr;
 	const Elf32_Phdr *phdr;
-	__u32 phnum, phoff, i;
+	__u32 phnum, phoff, i, note_cnt = 0;
 
 	ehdr = freader_fetch(r, 0, sizeof(Elf32_Ehdr));
 	if (!ehdr)
@@ -271,7 +276,7 @@ static int get_build_id_32(struct freader *r, unsigned char *build_id, __u32 *si
 
 		if (phdr->p_type == PT_NOTE &&
 		    !parse_build_id(r, build_id, size, READ_ONCE(phdr->p_offset),
-				    READ_ONCE(phdr->p_filesz)))
+				    READ_ONCE(phdr->p_filesz), &note_cnt))
 			return 0;
 	}
 	return -EINVAL;
@@ -282,7 +287,7 @@ static int get_build_id_64(struct freader *r, unsigned char *build_id, __u32 *si
 {
 	const Elf64_Ehdr *ehdr;
 	const Elf64_Phdr *phdr;
-	__u32 phnum, i;
+	__u32 phnum, i, note_cnt = 0;
 	__u64 phoff;
 
 	ehdr = freader_fetch(r, 0, sizeof(Elf64_Ehdr));
@@ -308,7 +313,7 @@ static int get_build_id_64(struct freader *r, unsigned char *build_id, __u32 *si
 
 		if (phdr->p_type == PT_NOTE &&
 		    !parse_build_id(r, build_id, size, READ_ONCE(phdr->p_offset),
-				    READ_ONCE(phdr->p_filesz)))
+				    READ_ONCE(phdr->p_filesz), &note_cnt))
 			return 0;
 	}
 
@@ -419,11 +424,12 @@ int build_id_parse_file(struct file *file, unsigned char *build_id, __u32 *size)
 int build_id_parse_buf(const void *buf, unsigned char *build_id, u32 buf_size)
 {
 	struct freader r;
+	u32 note_cnt = 0;
 	int err;
 
 	freader_init_from_mem(&r, buf, buf_size);
 
-	err = parse_build_id(&r, build_id, NULL, 0, buf_size);
+	err = parse_build_id(&r, build_id, NULL, 0, buf_size, &note_cnt);
 
 	freader_cleanup(&r);
 	return err;
-- 
2.53.0




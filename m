Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591131;
	b=2lg3ldQCN7Wy6MGb1mx9WHnt/1NSm9I8h1J3k11dqWrb0KpsUOmjkwsM3mZib2EERmgv
	 sGimkr89yo7h4WiMqCwsq72Q6ELN4MsPTP1Rgal4R5yqpmzaQADGIpzlXpb1tgGPj3XDa
	 8RJ4JRcuu+Izwz0lGsBNyI4KH6hMH1Gx5whaT4qckSdWpg6t1NqiKyj/Wn4TLtT+QQsJS
	 4/RfjYlsZGlyrqmpEkAdZLPBgMhmsnKk/Wwp9/fXGbHVhD+pfw501ojKvF7v0Ssw4f4BG
	 6zw+NOVwleT3xTutYv1dQY+RPEmNSxAZQdeZYJGZHG8erIpqYCfmFhWZRt7fpctoH2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cn5rUH/LqEYR2KCJXDoJWBOdHFISKEsWG/FrBt6pVFs=;
	b=3tEADbAMCMgAa0J5V0EsLlvizwUi99S2EjEUC1l92Ru6BXHoZxk4vghq4OdH+QsyodBS
	 ZOE7baDcp1P2o348iDS2cGXo4ifiu3Nn3RjikS6stQNZz2kNtfGbqsEdYazs8oSPjjdaf
	 fEIK1zyjN0e/YffSsYh5QdusxSiXkxj6VytC0kc/R58KaZ28PAJl0au2iucUfL/poBbOP
	 +PAvkUL0yIfykz00pjHWpSeM8fEzvk40+e6HnQsy1T9/dhfs+5/WGZYpVNgFQBK9BTfSM
	 Q8D1iPQG6QXq6nQfFkCUQUe/EdQ5GbkJKd0tB7TG7AvMihwwkT5ZQJHoz9ciAZRxAlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TGr/ioEt";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00A7606A690
	for <linux-embedded@vger.kernel.org>; Fri, 18 Dec 2026 10:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B00A7606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGr/ioEt
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so12776085e9.0
        for <linux-embedded@vger.kernel.org>; Fri, 18 Dec 2026 02:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591129; x=1798195929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cn5rUH/LqEYR2KCJXDoJWBOdHFISKEsWG/FrBt6pVFs=;
        b=TGr/ioEtln7/HpGuxEjl2qjA0fVAeZm+DiroEL9FoNG3z+iDPwCLHyG/G6F6wkGCh4
         VMVqLd38YPCTIAnRyfM84Em36EWkT+kKh6WIH75+SUGf0EuGmEpz3nQds7mQEIaGcZLA
         g1/T2syMT6731sv9+ZQh0sb5OaMng6C/iotX0UKzYC+EYNuzvg3hGnhgv5ErwAKd/3bX
         6Xr2dXJT2JMiNHSa4TuPn5v/2Vug3Pr0jJ0W2n5zgXhwtcI5y1Kog82vLmhl+3RtrakQ
         aY+qUJFWzx5X5tF7zkb1Jp/YNzNCBqHvY2oGfgywbFsUqv02pe1WYV4I0+xOdSV/QfqA
         VXOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591129; x=1798195929;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cn5rUH/LqEYR2KCJXDoJWBOdHFISKEsWG/FrBt6pVFs=;
        b=PDXP9ylmdhyTGez7AePCrMWAOosX2Qts2u+AWyj2ANFrsYif+nRYFPL5NSVucyqBpU
         Jyv75ZUO3ilqh8hbxDG5y38AFh29kBgqno6DpX7p6TQ9zP4CThlukQrQAfm43Ub92M+F
         CqOc0sVi98IdO6pUInNfYbQXDEyNXKQhUMZRzCBw3irne6qS9rAGammbA0n268Sgg6c0
         AwCYzKqmAwMzVNAXyFn0YwcJ6yA2vCWdaWkrZzmn3WBdKlmZi4bilViqno9VrIHbH1eR
         Jrzcoz56MXwX4pdUmbTxJabeLoQaTmNVAQD9LjfiOInM/jv9/SMwEv/Hoz71MXHT1ase
         e6pg==
X-Forwarded-Encrypted: i=1; AL+hErE2P3U/JO+cn325V9nNWSpuTLOiML6LDrki91mlqi5PyE76zqfr7jEWa2QUdbDsUCPSxMQ7jTYvnxGl044+FQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEw0CzRGLj8dClB/7b/semzIoQ2npFqHfkjCU7rwwaB0gpkMbae
	7sGcmPX87U8a7dpgu0bgZhgBc42wqyiwLER1F7MKpfHeblp2E1b+UgnT
X-Gm-Gg: AZFdTZfT+W2Mv0lAc4WusGZskq96i7CX10OLwC8cw6wRZzPnX6xhKMDUmejN5tWgqcu
	E1gQXY9YS1VAxY5enVbxiJzW152CRcYcyk5O0j63CB7XtRrjnMzIwGLfv9PElj1vlqQy57R3ApG
	8blBrVbYHThrysum2ACeicW9TE/tNUtSVVdlgLlIr+sg4AzTs2jU2fxmPQ5Rwg2tZFY7tgpt3XN
	B/p/cOKsSIvuFogllqe7U12OpPYP4pUL5X8UXTXqj3lk4DxhlkSxuiHV7cyMKayaLOSDUThYtc9
	fVjOR/A3ZIzOG1LUSdEJSZ0FxuVwQDwxwXIrQtMPecftS9EdLnuXob496enO27cP4LxmQ6wBWyX
	SeJq+dzzWQGsoWC9vfX+sOJwX5UHtplzS7Z7+B6XSAn7wMvO1aPmm8qYMc8UiF9rmpHIAau4IZ2
	G0eqtJmsBYKHuq+WRsK3dBgZXb+tITu4OyWagB7SxRXoNWhr6pcTfvWbloZ8EV2vJailDpJR+mT
	tMsdI3icKPdE6m8d27bfRApCdVcPMdccI3AUmcArgjXZAazWTA6exXnvhxBegFX4DgieWg0BEYp
	v7oA8llJpkBlgJfqjQ4PtgCJ2TIQ0CzRSOe7sGi6F4JnDkH+5ddV0JFIQIVT5Kq24cernHCIDgL
	h+A==
X-Received: by 2002:a05:600c:4694:b0:4bb:e5d9:d4f with SMTP id 5b1f17b1804b1-4bd9e0cc8camr83730325e9.21.1797591128852;
        Fri, 18 Dec 2026 02:52:08 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:08 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Ard Biesheuvel <ardb@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Helge Deller <deller@gmx.de>,
	Peter Jones <pjones@redhat.com>
Cc: Francesco Valla <francesco@valla.it>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Sam Ravnborg <sam@ravnborg.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	dri-devel@lists.freedesktop.org,
	linux-efi@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-embedded@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 3/6] fbdev: efifb: move the BMP headers to <video/bmp.h>
Date: Fri, 18 Dec 2026 11:51:57 +0100
Message-Id: <20261218105200.1179158-4-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218105200.1179158-1-maximpedraza@gmail.com>
References: <20261218105200.1179158-1-maximpedraza@gmail.com>
X-Mailing-List: linux-embedded@vger.kernel.org
List-Id: <linux-embedded.vger.kernel.org>
List-Post: <mailto:linux-embedded@vger.kernel.org>
List-Help: <mailto:linux-embedded+help@vger.kernel.org>
List-Subscribe: <mailto:linux-embedded+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-embedded+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-embedded+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The DRM splash client parses the same BMP headers as efifb. Rather than
keep a second copy of the structures, move them to include/video/bmp.h
with the magic number.

BMP is little endian whatever the CPU, so the header gives the fields
as __le16 and __le32, and efifb now reads them with
get_unaligned_le16() and get_unaligned_le32(). Width and height are
read signed, as the format has them. No change on the little endian
systems EFI runs on.

Suggested-by: Thomas Zimmermann <tzimmermann@suse.de>
Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/video/fbdev/efifb.c | 49 ++++++++++++++-----------------------
 include/video/bmp.h         | 40 ++++++++++++++++++++++++++++++
 2 files changed, 58 insertions(+), 31 deletions(-)
 create mode 100644 include/video/bmp.h

diff --git a/drivers/video/fbdev/efifb.c b/drivers/video/fbdev/efifb.c
index 3411be06d3e6..fd348a72f780 100644
--- a/drivers/video/fbdev/efifb.c
+++ b/drivers/video/fbdev/efifb.c
@@ -16,32 +16,13 @@
 #include <linux/platform_device.h>
 #include <linux/printk.h>
 #include <linux/sysfb.h>
+#include <linux/unaligned.h>
+#include <video/bmp.h>
 #include <video/vga.h>
 #include <asm/efi.h>
 #include <drm/drm_connector.h>  /* For DRM_MODE_PANEL_ORIENTATION_* */
 #include <drm/drm_panel_quirks.h> /* For drm_get_panel_orientation_quirk */
 
-struct bmp_file_header {
-	u16 id;
-	u32 file_size;
-	u32 reserved;
-	u32 bitmap_offset;
-} __packed;
-
-struct bmp_dib_header {
-	u32 dib_header_size;
-	s32 width;
-	s32 height;
-	u16 planes;
-	u16 bpp;
-	u32 compression;
-	u32 bitmap_size;
-	u32 horz_resolution;
-	u32 vert_resolution;
-	u32 colors_used;
-	u32 colors_important;
-} __packed;
-
 static bool use_bgrt = true;
 static bool request_mem_succeeded = false;
 static u64 mem_flags = EFI_MEMORY_WC | EFI_MEMORY_UC;
@@ -145,9 +126,10 @@ static bool efifb_bgrt_sanity_check(const struct screen_info *si, u32 bmp_width)
 
 static void efifb_show_boot_graphics(struct fb_info *info, const struct screen_info *si)
 {
-	u32 bmp_width, bmp_height, bmp_pitch, dst_x, y, src_y;
+	u32 bmp_width, bmp_height, bmp_pitch, bitmap_offset, dst_x, y, src_y;
 	struct bmp_file_header *file_header;
 	struct bmp_dib_header *dib_header;
+	s32 width, height;
 	void *bgrt_image = NULL;
 	u8 *dst = info->screen_base;
 
@@ -186,20 +168,25 @@ static void efifb_show_boot_graphics(struct fb_info *info, const struct screen_i
 		goto error;
 
 	file_header = bgrt_image;
-	if (file_header->id != 0x4d42 || file_header->reserved != 0)
+	if (get_unaligned_le16(&file_header->id) != BMP_FILE_MAGIC_ID ||
+	    get_unaligned_le32(&file_header->reserved) != 0)
 		goto error;
+	bitmap_offset = get_unaligned_le32(&file_header->bitmap_offset);
 
 	dib_header = bgrt_image + sizeof(*file_header);
-	if (dib_header->dib_header_size != 40 || dib_header->width < 0 ||
-	    dib_header->planes != 1 || dib_header->bpp != 24 ||
-	    dib_header->compression != 0)
+	width = get_unaligned_le32(&dib_header->width);
+	height = get_unaligned_le32(&dib_header->height);
+	if (get_unaligned_le32(&dib_header->dib_header_size) != 40 ||
+	    width < 0 || get_unaligned_le16(&dib_header->planes) != 1 ||
+	    get_unaligned_le16(&dib_header->bpp) != 24 ||
+	    get_unaligned_le32(&dib_header->compression) != 0)
 		goto error;
 
-	bmp_width = dib_header->width;
-	bmp_height = abs(dib_header->height);
+	bmp_width = width;
+	bmp_height = abs(height);
 	bmp_pitch = round_up(3 * bmp_width, 4);
 
-	if ((file_header->bitmap_offset + bmp_pitch * bmp_height) >
+	if ((bitmap_offset + bmp_pitch * bmp_height) >
 				bgrt_image_size)
 		goto error;
 
@@ -222,12 +209,12 @@ static void efifb_show_boot_graphics(struct fb_info *info, const struct screen_i
 
 		src_y = y - bgrt_tab.image_offset_y;
 		/* Positive header height means upside down row order */
-		if (dib_header->height > 0)
+		if (height > 0)
 			src_y = (bmp_height - 1) - src_y;
 
 		memset(dst, 0, bgrt_tab.image_offset_x * 4);
 		dst_x = bgrt_tab.image_offset_x;
-		efifb_copy_bmp(bgrt_image + file_header->bitmap_offset +
+		efifb_copy_bmp(bgrt_image + bitmap_offset +
 					    src_y * bmp_pitch,
 			       (u32 *)dst + dst_x, bmp_width, si);
 		dst_x += bmp_width;
diff --git a/include/video/bmp.h b/include/video/bmp.h
new file mode 100644
index 000000000000..8e97ded98dfb
--- /dev/null
+++ b/include/video/bmp.h
@@ -0,0 +1,40 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _VIDEO_BMP_H
+#define _VIDEO_BMP_H
+
+#include <linux/types.h>
+
+/* "BM", the first two bytes of a BMP file */
+#define BMP_FILE_MAGIC_ID 0x4d42
+
+/*
+ * The headers at the start of a BMP file. Every field is little endian,
+ * whatever the CPU, and the headers need not be aligned in memory: read them
+ * with get_unaligned_le16() and get_unaligned_le32().
+ */
+struct bmp_file_header {
+	__le16 id;
+	__le32 file_size;
+	__le32 reserved;
+	__le32 bitmap_offset;
+} __packed;
+
+/*
+ * BITMAPINFOHEADER. Width and height are signed: a negative width is
+ * invalid, and a negative height means the rows go top to bottom.
+ */
+struct bmp_dib_header {
+	__le32 dib_header_size;
+	__le32 width;
+	__le32 height;
+	__le16 planes;
+	__le16 bpp;
+	__le32 compression;
+	__le32 bitmap_size;
+	__le32 horz_resolution;
+	__le32 vert_resolution;
+	__le32 colors_used;
+	__le32 colors_important;
+} __packed;
+
+#endif /* _VIDEO_BMP_H */
-- 
2.39.5

